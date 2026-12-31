import { create, toBinary } from "@bufbuild/protobuf";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import {
  ControlKind,
  DemoContent,
  DemoFaders,
  DemoScene,
  LinkError,
  LockKind,
  ModuleType,
  OutputState,
  ProfileSchema,
  ProjectKind,
  ProjectPhase,
  PROTOCOL_VERSION,
  proveRecovery,
  provePairing,
  proveTrust,
  RequestKind,
  ResultCode,
  serviceMessage,
  startCablePairing,
  TourTopic,
  type CommanderMessage,
  type MessageCase,
  type MessageValue,
} from "../index.js";
import { VirtualCommander } from "./device.js";
import { virtualModule, virtualUid } from "./kit.js";
import { VirtualWire } from "./wire.js";

beforeEach(() => void vi.useFakeTimers({ toFake: ["setTimeout", "clearTimeout", "setInterval", "clearInterval", "Date"] }));
afterEach(() => void vi.useRealTimers());

const later = (ms = 0) => vi.advanceTimersByTimeAsync(ms);
const key = { moduleUid: virtualUid(1), kind: ControlKind.KEY, index: 0 };

async function code(result: Promise<unknown>): Promise<ResultCode> {
  const settled = result.then(
    (value) => (typeof value === "number" ? (value as ResultCode) : ResultCode.OK),
    (error: unknown) => {
      if (error instanceof LinkError && error.reason === "refused") {
        return error.code;
      }
      throw error;
    },
  );
  void settled.catch(() => {});
  // SHA-256 of the device runs outside of the fake clock.
  for (let turn = 0; turn < 20; turn++) {
    await new Promise((resolve) => setImmediate(resolve));
  }
  return settled;
}

async function connected(device = new VirtualCommander()) {
  const seen: CommanderMessage[] = [];
  const wire: VirtualWire = new VirtualWire(device, {
    onMessage: (message) => {
      seen.push(message);
      if (message.body.case === "hello") {
        wire.host.send({ case: "helloAck", value: { protocolVersion: PROTOCOL_VERSION, accepted: true } });
      }
    },
  });
  await later();
  const all = <Case extends MessageCase>(name: Case) =>
    seen.filter(({ body }) => body.case === name).map(({ body }) => body.value as MessageValue<Case>);
  const { host } = wire;
  const start = (content: DemoContent, shopMode = false) =>
    code(host.command({ case: "demoStart", value: { content, sound: true, shopMode } }));
  const stream = async (state: OutputState) => {
    host.send({ case: "sessionState", value: { stream: { state } } });
    await later();
  };
  return { device, wire, host, start, stream, all, last: <Case extends MessageCase>(name: Case) => all(name).at(-1) };
}

describe("the demo", () => {
  it("plays its scenes, tells the host what the faders show, and gives the controls to a hand", async () => {
    const { device, start, all, last } = await connected();
    expect(last("demoState")).toMatchObject({ content: DemoContent.UNSPECIFIED });
    expect(await start(DemoContent.SHOW)).toBe(ResultCode.OK);
    await later(20_000);
    expect(last("demoState")).toMatchObject({ content: DemoContent.SHOW, scene: DemoScene.WAVE });
    expect(last("stateUpdate")?.controls).toHaveLength(5);
    device.pressKey(key);
    await later();
    expect(last("demoState")).toMatchObject({ content: DemoContent.PLAYGROUND, scene: DemoScene.UNSPECIFIED });
    expect(all("keyEvent")).toEqual([]);
  });

  it("needs a module to play with, and no stream", async () => {
    const { start, stream, last } = await connected(new VirtualCommander({ modules: [virtualModule(ModuleType.CORE, 1)] }));
    expect(await start(DemoContent.PLAYGROUND)).toBe(ResultCode.NOT_FOUND);
    expect(await start(DemoContent.GUIDE)).toBe(ResultCode.OK);
    await stream(OutputState.LIVE);
    expect(last("demoState")).toMatchObject({ content: DemoContent.UNSPECIFIED });
    expect(await start(DemoContent.GUIDE)).toBe(ResultCode.ON_AIR);
  });

  it("steers a project of the host with a profile that is never stored", async () => {
    const { device, host, start, all, last } = await connected();
    const profile = toBinary(ProfileSchema, create(ProfileSchema, { name: "Demo", keyPages: 1 }));
    const send = () => code(host.transfer({ case: "profile", value: { temporary: true } }, profile).done);
    expect(await send()).toBe(ResultCode.NOT_ALLOWED);
    expect(await start(DemoContent.SESSION)).toBe(ResultCode.OK);
    expect(last("projectRequest")).toMatchObject({ kind: ProjectKind.DEMO, open: true });
    expect(await send()).toBe(ResultCode.OK);
    expect(device.profile?.name).toBe("Demo");
    device.pressKey(key);
    await later();
    expect(all("keyEvent")).toHaveLength(1);
    expect(await code(host.command({ case: "demoStop", value: {} }))).toBe(ResultCode.OK);
    expect(last("projectRequest")).toMatchObject({ kind: ProjectKind.DEMO, open: false });
    expect(device.profile?.name).not.toBe("Demo");
    expect(last("profileList")?.profiles).toHaveLength(1);
  });

  it("ends when the host has no project for it", async () => {
    const { host, start, last } = await connected();
    await start(DemoContent.SESSION);
    host.send({ case: "projectStatus", value: { kind: ProjectKind.DEMO, phase: ProjectPhase.REFUSED } });
    await later();
    expect(last("demoState")).toMatchObject({ content: DemoContent.UNSPECIFIED });
  });
});

describe("a demo that the host leads", () => {
  it("has a scene, the faders of the playground and the steps of the guide", async () => {
    const { device, host, start, last } = await connected();
    const control = (value: MessageValue<"demoControl">["control"]) => code(host.command({ case: "demoControl", value: { control: value } }));
    expect(await control({ case: "next", value: true })).toBe(ResultCode.NOT_ALLOWED);
    await start(DemoContent.SHOW);
    expect(await control({ case: "scene", value: DemoScene.CHASE })).toBe(ResultCode.OK);
    expect(last("demoState")).toMatchObject({ scene: DemoScene.CHASE, faders: DemoFaders.UNSPECIFIED });
    expect(await control({ case: "scene", value: DemoScene.UNSPECIFIED })).toBe(ResultCode.BAD_VALUE);
    expect(await control({ case: "faders", value: DemoFaders.FREE })).toBe(ResultCode.NOT_ALLOWED);
    expect(await control({ case: "play", value: true })).toBe(ResultCode.OK);
    expect(last("demoState")).toMatchObject({ content: DemoContent.PLAYGROUND, faders: DemoFaders.FOLLOW });
    expect(await control({ case: "faders", value: DemoFaders.MIRROR })).toBe(ResultCode.OK);
    expect(last("demoState")?.faders).toBe(DemoFaders.MIRROR);
    await start(DemoContent.GUIDE);
    expect(await control({ case: "next", value: true })).toBe(ResultCode.OK);
    expect(last("demoState")).toMatchObject({ step: 2, faders: DemoFaders.UNSPECIFIED });
    device.demo.shopCodeSet = true;
    await start(DemoContent.SHOW, true);
    expect(await control({ case: "play", value: true })).toBe(ResultCode.LOCKED);
  });
});

describe("the shop mode", () => {
  it("needs an exit code, and then refuses the host", async () => {
    const { device, host, start } = await connected();
    expect(await start(DemoContent.SHOW, true)).toBe(ResultCode.NOT_ALLOWED);
    device.demo.shopCodeSet = true;
    expect(await start(DemoContent.SHOW, true)).toBe(ResultCode.OK);
    expect(await code(host.command({ case: "settings", value: { sounds: true } }))).toBe(ResultCode.LOCKED);
    expect(await code(host.command({ case: "factoryReset", value: { pairings: true } }))).toBe(ResultCode.LOCKED);
    expect(await code(host.command({ case: "demoStop", value: {} }))).toBe(ResultCode.LOCKED);
    const image = { case: "firmware" as const, value: { moduleType: ModuleType.CORE, fwVersion: 0x000300 } };
    expect(await code(host.transfer(image, new Uint8Array(10)).done)).toBe(ResultCode.LOCKED);
  });

  it("stays locked through a stream and goes on after it", async () => {
    const { device, start, stream, last } = await connected();
    device.demo.shopCodeSet = true;
    await start(DemoContent.SHOW, true);
    await stream(OutputState.LIVE);
    expect(last("demoState")).toMatchObject({ content: DemoContent.UNSPECIFIED, shopMode: true });
    await stream(OutputState.IDLE);
    expect(last("demoState")).toMatchObject({ content: DemoContent.SHOW, shopMode: true });
  });

  it("ends with the key of a pairing, the recovery code or a service code", async () => {
    const { device, host, start, last, wire } = await connected();
    const uid = device.inventory[0]!.uid;
    const ask = () => code(host.command({ case: "request", value: { kind: RequestKind.UNLOCK_CHALLENGE } }));
    const unlock = async (prove: (challenge: MessageValue<"unlockChallenge">) => MessageValue<"unlock"> | object) => {
      const known = last("unlockChallenge");
      host.send({ case: "request", value: { kind: RequestKind.UNLOCK_CHALLENGE } });
      await later();
      expect(last("unlockChallenge")).not.toBe(known);
      return code(host.command({ case: "unlock", value: await prove(last("unlockChallenge")!) }));
    };
    expect(await ask()).toBe(ResultCode.NOT_ALLOWED);
    device.demo.shopCodeSet = true;
    device.unlock.recoveryCode = "40719925";

    const pairing = await startCablePairing("app");
    expect(await code(host.command({ case: "pairingOffer", value: { publicKey: pairing.publicKey, name: "Studio" } }))).toBe(ResultCode.OK);
    const longTerm = await pairing.finish(last("pairingOffer")!.publicKey);
    await start(DemoContent.SHOW, true);
    const stranger = { ...longTerm, id: new Uint8Array(8) };
    expect(await unlock((challenge) => provePairing(uid, challenge, stranger))).toBe(ResultCode.NOT_FOUND);
    const old = last("unlockChallenge")!;
    expect(await unlock(() => provePairing(uid, old, longTerm))).toBe(ResultCode.BAD_VALUE);
    expect(await code(host.command({ case: "unlock", value: await provePairing(uid, last("unlockChallenge")!, longTerm) }))).toBe(ResultCode.NOT_ALLOWED);
    expect(await unlock((challenge) => provePairing(uid, challenge, longTerm))).toBe(ResultCode.OK);
    expect(last("demoState")).toMatchObject({ content: DemoContent.UNSPECIFIED, shopMode: false });

    await start(DemoContent.SHOW, true);
    for (let i = 0; i < 5; i++) {
      expect(await unlock((challenge) => proveRecovery(uid, challenge, "11111111"))).toBe(ResultCode.BAD_VALUE);
    }
    expect(await unlock((challenge) => proveRecovery(uid, challenge, "4071-9925"))).toBe(ResultCode.BUSY);
    await later(30_000);
    expect(await unlock((challenge) => proveRecovery(uid, challenge, "4071-9925"))).toBe(ResultCode.OK);
    expect(device.demo.shopMode).toBe(false);

    await start(DemoContent.SHOW, true);
    const service = await crypto.subtle.generateKey({ name: "ECDSA", namedCurve: "P-256" }, true, ["sign", "verify"]);
    const sign = async ({ serviceNonce }: { serviceNonce: Uint8Array }) => {
      const signature = await crypto.subtle.sign({ name: "ECDSA", hash: "SHA-256" }, service.privateKey, serviceMessage(uid, serviceNonce));
      return { proof: { case: "service" as const, value: new Uint8Array(signature) } };
    };
    expect(await unlock(sign)).toBe(ResultCode.NOT_ALLOWED);
    device.unlock.serviceKey = new Uint8Array(await crypto.subtle.exportKey("raw", service.publicKey));
    const used = await sign(last("unlockChallenge")!);
    expect(await unlock(() => used)).toBe(ResultCode.OK);
    await start(DemoContent.SHOW, true);
    expect(await unlock(() => used)).toBe(ResultCode.BAD_VALUE);
    expect(device.demo.shopMode).toBe(true);
    wire.unplug();
  });

  it("shows something else when the host of the session is gone", async () => {
    const { device, wire, start } = await connected();
    device.demo.shopCodeSet = true;
    await start(DemoContent.SESSION, true);
    wire.unplug();
    expect(device.demo).toMatchObject({ content: DemoContent.SHOW, shopMode: true });
  });
});

describe("the tour", () => {
  it("asks for a project only for the steps in Studio", async () => {
    const { device, last, all } = await connected();
    device.demo.showTour(TourTopic.FADER, 5, 9);
    await later();
    expect(last("tourState")).toMatchObject({ topic: TourTopic.FADER, step: 5, steps: 9 });
    expect(all("projectRequest")).toEqual([]);
    device.demo.showTour(TourTopic.LIVE_SCENE, 8, 9);
    await later();
    expect(last("projectRequest")).toMatchObject({ kind: ProjectKind.TOUR, open: true });
    device.demo.endTour();
    await later();
    expect(last("projectRequest")).toMatchObject({ kind: ProjectKind.TOUR, open: false });
    expect(last("tourState")).toMatchObject({ topic: TourTopic.UNSPECIFIED });
  });

  it("starts for the host: everything, or the chapters of the modules", async () => {
    const { host, start, stream, last } = await connected();
    const tour = (whole: boolean) => code(host.command({ case: "tourStart", value: { whole } }));
    expect(await tour(true)).toBe(ResultCode.OK);
    expect(last("tourState")).toMatchObject({ topic: TourTopic.WELCOME, step: 1, steps: 9 });
    expect(await tour(false)).toBe(ResultCode.OK);
    expect(last("tourState")).toMatchObject({ topic: TourTopic.CORE_KEYS, step: 1, steps: 5 });
    await start(DemoContent.GUIDE);
    expect(await tour(true)).toBe(ResultCode.BUSY);
    await stream(OutputState.LIVE);
    expect(await tour(true)).toBe(ResultCode.ON_AIR);
    const alone = await connected(new VirtualCommander({ modules: [virtualModule(ModuleType.CORE, 1)] }));
    expect(await code(alone.host.command({ case: "tourStart", value: { whole: false } }))).toBe(ResultCode.OK);
    expect(alone.last("tourState")).toMatchObject({ topic: TourTopic.CORE_KEYS, step: 1, steps: 1 });
  });

  it("ends for the host, with its project", async () => {
    const { device, host, last } = await connected();
    expect(await code(host.command({ case: "tourStop", value: {} }))).toBe(ResultCode.OK);
    device.demo.showTour(TourTopic.LIVE_MIX, 9, 9);
    expect(await code(host.command({ case: "tourStop", value: {} }))).toBe(ResultCode.OK);
    expect(last("tourState")).toMatchObject({ topic: TourTopic.UNSPECIFIED });
    expect(last("projectRequest")).toMatchObject({ kind: ProjectKind.TOUR, open: false });
  });
});

describe("a tutorial that the host leads", () => {
  const profile = toBinary(ProfileSchema, create(ProfileSchema, { name: "Lesson", keyPages: 1 }));

  async function offered(device = new VirtualCommander()) {
    const all = await connected(device);
    const offer = (open: boolean, kind = ProjectKind.TOUR) => code(all.host.command({ case: "projectOffer", value: { kind, open } }));
    const send = () => code(all.host.transfer({ case: "profile", value: { temporary: true } }, profile).done);
    return { ...all, offer, send };
  }

  it("lends its profile and takes it back", async () => {
    const { device, offer, send, all, wire } = await offered();
    expect(await offer(false)).toBe(ResultCode.OK);
    expect(await offer(true, ProjectKind.DEMO)).toBe(ResultCode.BAD_VALUE);
    expect(await send()).toBe(ResultCode.NOT_ALLOWED);
    expect(await offer(true)).toBe(ResultCode.OK);
    expect(await offer(true)).toBe(ResultCode.OK);
    expect(await send()).toBe(ResultCode.OK);
    expect(device.profile?.name).toBe("Lesson");
    device.pressKey(key);
    await later();
    expect(all("keyEvent")).toHaveLength(1);
    expect(await offer(false)).toBe(ResultCode.OK);
    expect(device.profile?.name).not.toBe("Lesson");
    expect(all("projectRequest")).toEqual([]);
    expect(await send()).toBe(ResultCode.NOT_ALLOWED);

    expect(await offer(true)).toBe(ResultCode.OK);
    expect(await send()).toBe(ResultCode.OK);
    wire.unplug();
    expect(device.profile?.name).not.toBe("Lesson");
  });

  it("goes on in a rehearsal and ends with a real stream or with something on the device", async () => {
    const { device, host, start, stream, offer, send, last } = await offered();
    const closed = { kind: ProjectKind.TOUR, open: false };
    const lend = async () => {
      expect(await offer(true)).toBe(ResultCode.OK);
      expect(await send()).toBe(ResultCode.OK);
    };
    await lend();
    host.send({
      case: "sessionState",
      value: { stream: { state: OutputState.IDLE }, rehearsal: { stream: { state: OutputState.LIVE, elapsedS: 3 } } },
    });
    await later();
    expect(device.onAir).toBe(false);
    expect(device.profile?.name).toBe("Lesson");
    await stream(OutputState.LIVE);
    expect(last("projectRequest")).toMatchObject(closed);
    expect(device.profile?.name).not.toBe("Lesson");
    expect(await offer(true)).toBe(ResultCode.ON_AIR);
    await stream(OutputState.IDLE);

    for (const end of [
      () => start(DemoContent.GUIDE),
      () => Promise.resolve(device.demo.showTour(TourTopic.FADER, 1, 9)),
      () => code(host.command({ case: "profileActivate", value: { id: 1 } })),
    ]) {
      await lend();
      await end();
      await later();
      expect(last("projectRequest")).toMatchObject(closed);
      expect(device.profile?.name).not.toBe("Lesson");
      device.demo.stop();
      device.demo.endTour();
    }
  });

  it("waits for what the device does, and for its locks", async () => {
    const { device, start, offer } = await offered();
    await start(DemoContent.GUIDE);
    expect(await offer(true)).toBe(ResultCode.BUSY);
    device.demo.stop();
    device.demo.showTour(TourTopic.LIVE_OUTPUT, 9, 10);
    expect(await offer(true)).toBe(ResultCode.BUSY);
    device.demo.endTour();
    device.setLock(LockKind.PIN, 5, true);
    expect(await offer(true)).toBe(ResultCode.LOCKED);
    expect(await offer(false)).toBe(ResultCode.OK);
    device.setLock(LockKind.UNSPECIFIED);
    device.demo.shopCodeSet = true;
    await start(DemoContent.SHOW, true);
    expect(await offer(true)).toBe(ResultCode.LOCKED);
  });
});

describe("the lock of the device", () => {
  it("silences the controls and closes the device to a host that it does not trust", async () => {
    const { device, host, last, all, wire } = await connected();
    const uid = device.inventory[0]!.uid;
    const settings = () => code(host.command({ case: "settings", value: { sounds: true } }));
    const unlock = async (prove: (challenge: MessageValue<"unlockChallenge">) => Promise<object>) => {
      host.send({ case: "request", value: { kind: RequestKind.UNLOCK_CHALLENGE } });
      await later();
      return code(host.command({ case: "unlock", value: await prove(last("unlockChallenge")!) }));
    };
    expect(last("lockState")).toMatchObject({ kind: LockKind.UNSPECIFIED, locked: false, trusted: false });
    const pairing = await startCablePairing("app");
    await code(host.command({ case: "pairingOffer", value: { publicKey: pairing.publicKey, name: "Studio" } }));
    const longTerm = await pairing.finish(last("pairingOffer")!.publicKey);

    device.setLock(LockKind.PIN, 5, true);
    device.pressKey(key);
    device.releaseKey(key);
    const fader = { moduleUid: device.inventory.find(({ faderCount }) => faderCount > 0)!.uid, kind: ControlKind.FADER, index: 0 };
    const { position } = device.fader(fader);
    device.moveFader(fader, position + 500);
    device.moveFader(fader, position + 900);
    device.releaseFader(fader);
    await later();
    expect(device.fader(fader)).toEqual({ position, touch: false });
    expect([...all("keyEvent"), ...all("faderEvent")]).toEqual([]);
    expect(last("lockState")).toMatchObject({ kind: LockKind.PIN, minutes: 5, locked: true });
    expect(await settings()).toBe(ResultCode.LOCKED);

    expect(await unlock(async (challenge) => ({ ...(await provePairing(uid, challenge, longTerm)), keepLock: true }))).toBe(ResultCode.BAD_VALUE);
    expect(await unlock((challenge) => proveTrust(uid, challenge, longTerm))).toBe(ResultCode.OK);
    expect(last("lockState")).toMatchObject({ locked: true, trusted: true });
    expect(await code(host.command({ case: "lockChange", value: { minutes: 0 } }))).toBe(ResultCode.OK);
    expect(last("lockState")).toMatchObject({ minutes: 0, locked: true, trusted: true });
    expect(await settings()).toBe(ResultCode.OK);
    expect(await code(host.command({ case: "pairingRemove", value: { id: longTerm.id } }))).toBe(ResultCode.OK);
    expect(last("lockState")).toMatchObject({ locked: true, trusted: false });
    expect(await settings()).toBe(ResultCode.LOCKED);
    wire.unplug();
  });

  it("closes at the word of a host, and gives its minutes only to one that it trusts", async () => {
    const { device, host, stream, last } = await connected();
    const change = (value: { minutes?: number; now?: boolean }) => code(host.command({ case: "lockChange", value }));
    expect(await change({ now: true })).toBe(ResultCode.NOT_FOUND);
    device.setLock(LockKind.PIN, 5);
    expect(await change({})).toBe(ResultCode.BAD_VALUE);
    expect(await change({ minutes: 7 })).toBe(ResultCode.BAD_VALUE);
    expect(await change({ minutes: 0 })).toBe(ResultCode.NOT_ALLOWED);
    expect(last("lockState")).toMatchObject({ minutes: 5, locked: false });
    await stream(OutputState.LIVE);
    expect(await change({ now: true })).toBe(ResultCode.ON_AIR);
    await stream(OutputState.IDLE);
    expect(await change({ now: true })).toBe(ResultCode.OK);
    expect(last("lockState")).toMatchObject({ kind: LockKind.PIN, minutes: 5, locked: true });
    expect(await change({ now: true })).toBe(ResultCode.LOCKED);
  });

  it("is gone after a proof without keep_lock", async () => {
    const { device, host, last } = await connected();
    device.setLock(LockKind.PATTERN, 0, true);
    device.unlock.recoveryCode = "40719925";
    host.send({ case: "request", value: { kind: RequestKind.UNLOCK_CHALLENGE } });
    await later();
    const proof = await proveRecovery(device.inventory[0]!.uid, last("unlockChallenge")!, "40719925");
    expect(await code(host.command({ case: "unlock", value: proof }))).toBe(ResultCode.OK);
    expect(last("lockState")).toMatchObject({ kind: LockKind.UNSPECIFIED, locked: false });
    device.pressKey(key);
    await later();
    expect(last("keyEvent")).toMatchObject({ down: true });
  });
});
