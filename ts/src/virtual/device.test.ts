import { create, fromBinary, toBinary } from "@bufbuild/protobuf";
import {
  ActionKind,
  ControlKind,
  Feature,
  FileFormat,
  Gesture,
  LinkError,
  LockCodeState,
  LockKind,
  ModuleFault,
  ModuleState,
  ModuleType,
  OutputState,
  PairingState,
  PowerState,
  ProfileSchema,
  RequestKind,
  RESET_DECKS_TIMEOUT_MS,
  ResultCode,
  UpdateState,
  PROTOCOL_VERSION,
  Theme,
  type CommanderMessage,
  type MessageBody,
  type MessageCase,
  type MessageValue,
  type Profile,
  startCablePairing,
} from "../index.js";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { controlKey, VirtualCommander, type VirtualOptions } from "./device.js";
import { virtualModule, virtualUid } from "./kit.js";
import { VirtualWire } from "./wire.js";

const CORE = virtualUid(1);
const BAY = virtualUid(2);
const DECK = virtualUid(3);
const MASTER = virtualUid(5);
const deckKey = (index: number) => ({ moduleUid: DECK, kind: ControlKind.KEY, index });
const coreKey = (index: number) => ({ moduleUid: CORE, kind: ControlKind.KEY, index });
const masterFader = { moduleUid: MASTER, kind: ControlKind.FADER, index: 0 };

beforeEach(() => void vi.useFakeTimers({ toFake: ["setTimeout", "clearTimeout"] }));
afterEach(() => void vi.useRealTimers());

const later = (ms = 0) => vi.advanceTimersByTimeAsync(ms);

/** A host as the Studio page will be: it accepts the version and keeps what comes. */
async function connected(options: VirtualOptions = {}, accepted = true) {
  const device = new VirtualCommander(options);
  const seen: CommanderMessage[] = [];
  const profiles: Profile[] = [];
  const wire: VirtualWire = new VirtualWire(device, {
    onMessage: (message) => {
      seen.push(message);
      if (message.body.case === "hello") {
        wire.host.send({ case: "helloAck", value: { protocolVersion: PROTOCOL_VERSION, accepted } });
      }
    },
    onTransfer: (_, content) => {
      profiles.push(fromBinary(ProfileSchema, content));
      return ResultCode.OK;
    },
  });
  await later();
  const all = <C extends MessageCase>(name: C) =>
    seen.filter((message) => message.body.case === name).map((message) => message.body.value as MessageValue<C>);
  const last = <C extends MessageCase>(name: C) => all(name).at(-1);
  return { device, wire, host: wire.host, seen, profiles, all, last };
}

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

async function keyFile(content: Uint8Array, id?: Uint8Array) {
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", content.slice().buffer));
  return {
    case: "keyFile" as const,
    value: { id: id ?? digest.slice(0, 8), format: FileFormat.GIF, name: "logo.gif", length: content.length },
  };
}

describe("the whole way of a host", () => {
  it("connects, reads the set, maps a key, saves the profile and sends a key file", async () => {
    const { device, host, all, last, profiles } = await connected();
    expect(all("hello")[0]).toMatchObject({ name: "Commander", protocolVersion: PROTOCOL_VERSION });
    expect(last("inventory")?.modules.map((module) => module.type)).toEqual([
      ModuleType.CORE,
      ModuleType.BAY,
      ModuleType.DECK,
      ModuleType.ENCODER_DECK,
      ModuleType.STRIP_MASTER,
      ...Array<ModuleType>(4).fill(ModuleType.STRIP_CHANNEL),
    ]);
    expect(last("keyPage")).toMatchObject({ page: 0, visible: true });

    expect(await code(host.command({ case: "profileRead", value: { id: 1 } }))).toBe(ResultCode.OK);
    const profile = profiles[0];
    if (profile === undefined) {
      throw new Error("the device sent no profile");
    }
    expect(profile).toMatchObject({ name: "Fabryczny", revision: 1 });

    const picture = Uint8Array.from({ length: 700_000 }, (_, index) => index & 0xff);
    const about = await keyFile(picture);
    expect(await code(host.transfer(about, picture).done)).toBe(ResultCode.OK);
    expect(await code(host.ask({ case: "request", value: { kind: RequestKind.KEY_FILE_LIST } }, "keyFileList"))).toBe(ResultCode.OK);
    expect(last("keyFileList")).toMatchObject({ total: 1, freeBytes: device.freeBytes });
    expect(last("keyFileList")?.files[0]).toMatchObject({ name: "logo.gif", length: 700_000 });

    profile.keyPages = 2;
    profile.mappings.push(
      ...create(ProfileSchema, {
        mappings: [
          { control: deckKey(0), gesture: Gesture.PRESS, action: { kind: ActionKind.KEY_PAGE_NEXT }, label: "Dalej" },
          { control: deckKey(1), page: 1, gesture: Gesture.HOLD, action: { kind: ActionKind.STREAM_STOP }, holdMs: 1000 },
        ],
      }).mappings,
    );
    const write = { case: "profile" as const, value: { id: 1, baseRevision: 1 } };
    expect(await code(host.transfer(write, toBinary(ProfileSchema, profile)).done)).toBe(ResultCode.OK);
    expect(last("profileList")?.profiles[0]).toMatchObject({ id: 1, revision: 2 });

    device.pressKey(deckKey(0));
    await later();
    expect(last("keyEvent")).toMatchObject({ down: true, page: 0, control: { index: 0 } });
    expect(last("keyPage")).toMatchObject({ page: 1 });
  });

  it("changes the brightness, or the sensitivity while it is automatic", async () => {
    const { host, device, last } = await connected();
    const profile = device.profiles.get(1)!;
    profile.mappings.push(
      ...create(ProfileSchema, {
        mappings: [
          { control: deckKey(0), gesture: Gesture.PRESS, action: { kind: ActionKind.BRIGHTNESS, number: 30 } },
          { control: deckKey(1), gesture: Gesture.PRESS, action: { kind: ActionKind.BRIGHTNESS_AUTO_TOGGLE } },
        ],
      }).mappings,
    );
    const write = { case: "profile" as const, value: { id: 1, baseRevision: 1 } };
    expect(await code(host.transfer(write, toBinary(ProfileSchema, profile)).done)).toBe(ResultCode.OK);
    device.pressKey(deckKey(0));
    await later();
    expect(last("settings")).toMatchObject({ brightnessAuto: true, brightnessSensitivity: 30, brightnessPercent: 70 });
    device.pressKey(deckKey(1));
    device.pressKey(deckKey(0));
    await later();
    expect(last("settings")).toMatchObject({ brightnessAuto: false, brightnessSensitivity: 30, brightnessPercent: 30 });
  });
});

describe("profiles", () => {
  it("refuse a write on an old revision, too long texts and the removal of the active one", async () => {
    const { host, device } = await connected();
    const send = (id: number, baseRevision: number, name: string) =>
      code(
        host.transfer({ case: "profile", value: { id, baseRevision } }, toBinary(ProfileSchema, create(ProfileSchema, { id, name })))
          .done,
      );
    expect(await send(2, 0, "Nagranie")).toBe(ResultCode.OK);
    expect(await send(2, 0, "Inny")).toBe(ResultCode.CONFLICT);
    expect(await send(2, 1, "ą".repeat(17))).toBe(ResultCode.BAD_LENGTH);
    expect(device.profiles.get(2)).toMatchObject({ name: "Nagranie", revision: 1 });

    expect(await code(host.command({ case: "profileDelete", value: { id: 1 } }))).toBe(ResultCode.NOT_ALLOWED);
    expect(await code(host.command({ case: "profileActivate", value: { id: 2 } }))).toBe(ResultCode.OK);
    expect(await code(host.command({ case: "profileDelete", value: { id: 1 } }))).toBe(ResultCode.OK);
    expect(await code(host.command({ case: "profileActivate", value: { id: 1 } }))).toBe(ResultCode.NOT_FOUND);
  });

  it("hold no more than eight", async () => {
    const { host } = await connected();
    const send = (id: number) => code(host.transfer({ case: "profile", value: { id, baseRevision: 0 } }, new Uint8Array(0)).done);
    for (let id = 2; id <= 8; id++) {
      expect(await send(id)).toBe(ResultCode.OK);
    }
    expect(await send(9)).toBe(ResultCode.NO_SPACE);
  });
});

describe("key files and stills", () => {
  it("are checked before and after the content", async () => {
    const { host, device } = await connected({ storageBytes: 1000 });
    const small = new Uint8Array(600).fill(7);
    expect(await code(host.transfer(await keyFile(small, new Uint8Array(8)), small).done)).toBe(ResultCode.BAD_VALUE);
    expect(await code(host.transfer(await keyFile(small), small).done)).toBe(ResultCode.OK);
    const other = new Uint8Array(600).fill(8);
    expect(await code(host.transfer(await keyFile(other), other).done)).toBe(ResultCode.NO_SPACE);
    expect(await code(host.transfer(await keyFile(small), small).done)).toBe(ResultCode.OK);
    expect(device.files.size).toBe(1);
  });

  it("keep only the newest still of a camera", async () => {
    const { host, device } = await connected();
    const still = (number: number) =>
      code(host.transfer({ case: "still", value: { sourceId: "cam", number } }, new Uint8Array([number])).done);
    await still(5);
    await still(4);
    expect(device.stills.get("cam")).toMatchObject({ number: 5 });
  });
});

describe("controls", () => {
  it("report a hold once and only for a mapping with a hold", async () => {
    const { device, all } = await connected();
    device.pressKey(coreKey(5));
    await later(1500);
    device.releaseKey(coreKey(5));
    device.pressKey(coreKey(0));
    await later(1500);
    expect(all("keyEvent").map(({ control, down, held }) => [control?.index, down, held])).toEqual([
      [5, true, false],
      [5, true, true],
      [5, false, false],
      [0, true, false],
    ]);
  });

  it("do not pull a fader out of the hand", async () => {
    const { device, host } = await connected();
    const toFader = (position: number) =>
      host.send({
        case: "stateUpdate",
        value: { controls: [{ control: masterFader, value: { case: "fader", value: { position } }, text: "-6.0 dB" }] },
      });
    device.moveFader(masterFader, 9000);
    toFader(100);
    await later();
    expect(device.fader(masterFader)).toEqual({ position: 9000, touch: true });
    device.releaseFader(masterFader);
    toFader(100);
    await later();
    expect(device.fader(masterFader)).toEqual({ position: 100, touch: false });
    expect(device.states.get(controlKey(masterFader))?.text).toBe("-6.0 dB");
  });
});

describe("the set and its faults", () => {
  it("takes a bay out with its inserts and puts a strip in", async () => {
    const { device, all, last } = await connected();
    device.detach(BAY);
    device.attach(virtualModule(ModuleType.STRIP_CHANNEL, 20));
    device.fault(MASTER, ModuleFault.FADER_STALL);
    device.setPower(PowerState.PD_TOO_WEAK);
    await later();
    expect(all("moduleEvent").map(({ module, fault }) => [module?.type, module?.state, fault])).toEqual([
      [ModuleType.BAY, ModuleState.DETACHED, 0],
      [ModuleType.DECK, ModuleState.DETACHED, 0],
      [ModuleType.ENCODER_DECK, ModuleState.DETACHED, 0],
      [ModuleType.STRIP_CHANNEL, ModuleState.READY, 0],
      [ModuleType.STRIP_MASTER, ModuleState.FAULT, ModuleFault.FADER_STALL],
    ]);
    expect(last("powerStatus")).toMatchObject({ state: PowerState.PD_TOO_WEAK, minSupplyWatts: 45 });
    expect(() => device.pressKey(deckKey(0))).toThrow();
  });

  it("repeats a damaged transfer and reports a pulled cable", async () => {
    const { wire, host, device } = await connected();
    const content = new Uint8Array(100_000).fill(3);
    const about = await keyFile(content);
    wire.fail("toDevice", "lose");
    const repeated = host.transfer(about, content).done;
    await later(1000);
    wire.fail("toDevice", "damage", 2);
    await later(5000);
    expect(await code(repeated)).toBe(ResultCode.OK);

    const cut = host.transfer(about, content).done.catch((error: unknown) => error);
    wire.unplug();
    expect(await cut).toMatchObject({ reason: "closed" });
    expect(device.hostAccepted).toBe(false);
    expect(device.files.size).toBe(1);
  });

  it("stays silent for a host with another version", async () => {
    const { host, seen } = await connected({}, false);
    expect(seen.map((message) => message.body.case)).toEqual(["hello"]);
    expect(await code(host.command({ case: "profileActivate", value: { id: 1 } }))).toBe(ResultCode.BAD_VERSION);
  });
});

describe("settings, pairing and firmware", () => {
  it("write only the fields that are present", async () => {
    const { host, last } = await connected();
    expect(await code(host.command({ case: "settings", value: { sounds: true } }))).toBe(ResultCode.OK);
    expect(last("settings")).toMatchObject({ sounds: true, brightnessPercent: 70, deviceName: "Commander" });
    expect(await code(host.command({ case: "settings", value: { brightnessPercent: 101 } }))).toBe(ResultCode.BAD_VALUE);
  });

  it("choose the theme, or follow the one of Studio and keep it without the cable", async () => {
    const { host, wire, device } = await connected();
    const choose = (theme: Theme) => code(host.command({ case: "settings", value: { theme } }));
    host.send({ case: "sessionState", value: { hostTheme: Theme.LIGHT } });
    await later();
    expect(device.theme).toBe(Theme.DARK);
    expect(await choose(Theme.UNSPECIFIED)).toBe(ResultCode.BAD_VALUE);
    expect(await choose(Theme.HOST)).toBe(ResultCode.OK);
    expect(device.theme).toBe(Theme.LIGHT);
    wire.unplug();
    expect(device.theme).toBe(Theme.LIGHT);
  });

  it("pair on the cable and forget on request", async () => {
    const { host, last } = await connected();
    const offer = (publicKey: Uint8Array) => code(host.command({ case: "pairingOffer", value: { publicKey, name: "Studio" } }));
    expect(await offer(new Uint8Array(65).fill(4))).toBe(ResultCode.BAD_VALUE);
    const app = await startCablePairing("app");
    expect(await offer(app.publicKey)).toBe(ResultCode.OK);
    await later();
    const { id } = await app.finish(last("pairingOffer")!.publicKey);
    expect(last("pairingList")?.pairings).toMatchObject([{ name: "Studio", id }]);
    expect(await code(host.command({ case: "pairingRemove", value: { id } }))).toBe(ResultCode.OK);
    expect(last("pairingList")?.pairings).toEqual([]);
  });

  it("asks for the code of the lock before a new host may pair", async () => {
    const { host, device, last } = await connected();
    const app = await startCablePairing("app");
    const offer = () => code(host.command({ case: "pairingOffer", value: { publicKey: app.publicKey, name: "Studio" } }));
    device.setLock(LockKind.PIN);
    expect(await offer()).toBe(ResultCode.LOCKED);
    await later();
    expect(last("pairingStatus")?.state).toBe(PairingState.CONFIRMING);
    device.answerCode(false);
    await later();
    expect(last("pairingStatus")?.state).toBe(PairingState.REJECTED);

    expect(await offer()).toBe(ResultCode.LOCKED);
    device.answerCode(true);
    await later();
    expect(last("pairingStatus")).toMatchObject({ state: PairingState.OFFERED, secondsLeft: 60 });
    expect(await offer()).toBe(ResultCode.OK);
    await later();
    expect(last("pairingList")?.pairings).toHaveLength(1);
    expect(await offer()).toBe(ResultCode.LOCKED); // one offer for one code

    device.answerCode(true);
    await later(60_000);
    expect(last("pairingStatus")?.state).toBe(PairingState.EXPIRED);
    expect(await offer()).toBe(ResultCode.LOCKED);
    device.answerCode(false);
    await later();
    host.send({ case: "sessionState", value: { stream: { state: OutputState.LIVE } } });
    expect(await offer()).toBe(ResultCode.ON_AIR);
    host.send({ case: "sessionState", value: {} });

    const reset = () => code(host.command({ case: "factoryReset", value: { pairings: true } }));
    expect(await reset()).toBe(ResultCode.LOCKED);
    device.answerCode(true);
    expect(await reset()).toBe(ResultCode.OK);
    expect(device.lock.kind).toBe(LockKind.PIN); // only its code takes it off
    device.setLock(LockKind.UNSPECIFIED);
    expect(await offer()).toBe(ResultCode.OK);
  });

  it("asks for the code of the lock before a reset, the last program and the end of a pairing", async () => {
    const { host, device, last } = await connected();
    const app = await startCablePairing("app");
    const reset = (value: { settings?: boolean; profiles?: boolean; decks?: boolean }) => code(host.command({ case: "factoryReset", value }));
    const goBack = () => code(host.command({ case: "firmwareGoBack", value: {} }));
    const remove = (id: Uint8Array) => code(host.command({ case: "pairingRemove", value: { id } }));
    await code(host.command({ case: "pairingOffer", value: { publicKey: app.publicKey, name: "Studio" } }));
    await later();
    const { id } = last("pairingList")!.pairings[0]!;
    const own = last("versions")?.modules[0]?.fwVersion;
    device.setLock(LockKind.PIN);
    device.settings.deviceName = "Mine";

    // refused, and the question is there; what is wrong anyway is refused without it
    expect(await reset({ settings: true })).toBe(ResultCode.LOCKED);
    await later();
    expect(last("lockCodeStatus")?.state).toBe(LockCodeState.ASKED);
    expect([device.code, device.codeFor, device.settings.deviceName]).toEqual(["asks", "factoryReset", "Mine"]);
    expect(await goBack()).toBe(ResultCode.BUSY); // one question at a time
    expect(await reset({})).toBe(ResultCode.BAD_VALUE);
    device.answerCode(false);
    await later();
    expect(last("lockCodeStatus")?.state).toBe(LockCodeState.CANCELLED);
    expect(await remove(new Uint8Array(8))).toBe(ResultCode.NOT_FOUND);

    // the code is for the command that the device has shown, and for one time
    expect(await reset({ settings: true })).toBe(ResultCode.LOCKED);
    device.answerCode(true);
    await later();
    expect(last("lockCodeStatus")).toMatchObject({ state: LockCodeState.RIGHT, secondsLeft: 60 });
    expect(await reset({ settings: true, profiles: true })).toBe(ResultCode.LOCKED);
    device.answerCode(true);
    expect(await reset({ settings: true, profiles: true })).toBe(ResultCode.OK);
    expect(device.settings.deviceName).not.toBe("Mine");
    expect(await reset({ settings: true, profiles: true })).toBe(ResultCode.LOCKED);
    device.answerCode(true);
    device.expireCode();
    await later();
    expect(last("lockCodeStatus")?.state).toBe(LockCodeState.EXPIRED);

    expect(await goBack()).toBe(ResultCode.LOCKED);
    expect(last("versions")?.modules[0]?.fwVersion).toBe(own);
    device.answerCode(true);
    expect(await goBack()).toBe(ResultCode.OK);
    expect(await remove(id)).toBe(ResultCode.LOCKED);
    device.answerCode(true);
    expect(await remove(id)).toBe(ResultCode.OK);

    // a device that does not know it yet
    device.features = device.features.filter((feature) => feature !== Feature.LOCK_CODE);
    expect(await reset({ settings: true })).toBe(ResultCode.OK);
  });

  it("update a module, but never on the air", async () => {
    const { host, device, last } = await connected();
    const image = { case: "firmware" as const, value: { moduleType: ModuleType.STRIP_MASTER, fwVersion: 0x000300 } };
    const install = () => code(host.command({ case: "firmwareInstall", value: { moduleUid: MASTER, fwVersion: 0x000300 } }));
    expect(await install()).toBe(ResultCode.NOT_FOUND);
    expect(await code(host.transfer(image, new Uint8Array(5000)).done)).toBe(ResultCode.OK);
    host.send({ case: "sessionState", value: { stream: { state: OutputState.LIVE } } });
    expect(await install()).toBe(ResultCode.ON_AIR);
    host.send({ case: "sessionState", value: {} });
    expect(await install()).toBe(ResultCode.OK);
    expect(await install()).toBe(ResultCode.BUSY);
    await later(2000);
    expect(last("firmwareStatus")).toMatchObject({ percent: 100, state: UpdateState.DONE });
    expect(device.inventory.find((module) => module.type === ModuleType.STRIP_MASTER)).toMatchObject({
      fwVersion: 0x000300,
      state: ModuleState.READY,
    });
  });

  it("erase only what is chosen", async () => {
    const { host, device, last } = await connected();
    const reset = (value: { settings?: boolean; profiles?: boolean; pairings?: boolean }) =>
      code(host.command({ case: "factoryReset", value }));
    expect(await code(host.command({ case: "settings", value: { sounds: true } }))).toBe(ResultCode.OK);
    device.demo.shopCodeSet = true;
    expect(await reset({})).toBe(ResultCode.BAD_VALUE);
    expect(await reset({ profiles: true })).toBe(ResultCode.OK);
    expect(device.settings.sounds).toBe(true);
    expect(await reset({ settings: true })).toBe(ResultCode.OK);
    expect(device.settings.sounds).toBe(false);
    expect(device.demo.shopCodeSet).toBe(true);
    expect(await reset({ pairings: true })).toBe(ResultCode.OK);
    expect(device.demo.shopCodeSet).toBe(false);
    expect(last("versions")?.modules).toHaveLength(device.inventory.length);
  });

  it("erase the decks in the bays first, and say how many", async () => {
    const { host, device, all } = await connected();
    expect(all("hello")[0]?.features).toContain(Feature.RESET_DECKS);
    const reset = async (value: { settings?: boolean; decks?: boolean }) => {
      const result = host.command({ case: "factoryReset", value }, RESET_DECKS_TIMEOUT_MS).then(
        () => ({ code: ResultCode.OK, detail: 0 }),
        ({ code: refused, detail }: LinkError) => ({ code: refused, detail }),
      );
      await vi.advanceTimersByTimeAsync(5000);
      return result;
    };
    const live = (state: OutputState) => host.send({ case: "sessionState", value: { stream: { state } } });
    device.settings.sounds = true;
    expect(await reset({ decks: true })).toEqual({ code: ResultCode.BAD_VALUE, detail: 0 });
    device.deckReset = { delayMs: 4000, listens: false };
    expect(await reset({ settings: true, decks: true })).toEqual({ code: ResultCode.NOT_FOUND, detail: 0 });
    device.deckReset = { delayMs: 4000, listens: true, erased: 0 };
    expect(await reset({ settings: true, decks: true })).toEqual({ code: ResultCode.FAILED, detail: 0 });
    live(OutputState.LIVE);
    expect(await reset({ settings: true, decks: true })).toEqual({ code: ResultCode.ON_AIR, detail: 0 });
    live(OutputState.IDLE);
    device.deckReset = { delayMs: 4000, listens: true };
    const late = reset({ settings: true, decks: true });
    live(OutputState.LIVE);
    expect(await late).toEqual({ code: ResultCode.ON_AIR, detail: 1 });
    live(OutputState.IDLE);
    expect(device.settings.sounds).toBe(true);
    expect(await reset({ settings: true, decks: true })).toEqual({ code: ResultCode.OK, detail: 0 });
    expect(device.settings.sounds).toBe(false);
  });

  it("go back to the program before, when there is one that is allowed", async () => {
    const { host, device, last } = await connected();
    const back = () => code(host.command({ case: "firmwareGoBack", value: {} }));
    const core = () => last("versions")?.modules[0];
    const { fwVersion, previousFwVersion } = core() ?? {};
    expect(await back()).toBe(ResultCode.OK);
    expect(core()).toMatchObject({ fwVersion: previousFwVersion, previousFwVersion: fwVersion });
    device.previousFirmware = 1;
    expect(await back()).toBe(ResultCode.TOO_OLD);
    device.previousFirmware = 0;
    expect(await back()).toBe(ResultCode.NOT_FOUND);
  });

  it("calibrate a fader, but not on the air and not without power for the motors", async () => {
    const { host, device } = await connected();
    const calibrate = (number: number) =>
      code(host.command({ case: "faderCalibrate", value: { control: { moduleUid: virtualUid(number), kind: ControlKind.FADER, index: 0 } } }));
    expect(await calibrate(5)).toBe(ResultCode.OK);
    expect(await calibrate(3)).toBe(ResultCode.NOT_FOUND);
    device.setPower(PowerState.PD_REQUIRED);
    expect(await calibrate(5)).toBe(ResultCode.NOT_ALLOWED);
    device.setPower(PowerState.LIMITED);
    host.send({ case: "sessionState", value: { recording: { state: OutputState.LIVE } } });
    expect(await calibrate(5)).toBe(ResultCode.ON_AIR);
  });

  it("do nothing new on an older program", async () => {
    const { host, device, all } = await connected({ features: [] });
    expect(all("hello")[0]?.features).toEqual([]);
    const bodies: MessageBody[] = [
      { case: "firmwareGoBack", value: {} },
      { case: "tourStart", value: { whole: true } },
      { case: "lockChange", value: { now: true } },
      { case: "demoControl", value: { control: { case: "next", value: true } } },
    ];
    for (const body of bodies) {
      expect(await code(host.command(body))).toBe(ResultCode.UNKNOWN_MESSAGE);
    }
    device.deckReset = { delayMs: 0, listens: false };
    expect(await code(host.command({ case: "factoryReset", value: { settings: true, decks: true } }))).toBe(ResultCode.OK);
  });

  it("refuse an image that is older than the last good one allows", async () => {
    const { host, last } = await connected();
    const send = (fwVersion: number, oldestAllowed: number) =>
      code(host.transfer({ case: "firmware", value: { moduleType: ModuleType.BAY, fwVersion, oldestAllowed } }, new Uint8Array(100)).done);
    expect(await send(0x000050, 0)).toBe(ResultCode.TOO_OLD);
    expect(await send(0x000400, 0x000300)).toBe(ResultCode.OK);
    // Only a program that has started raises the floor.
    expect(await send(0x000200, 0)).toBe(ResultCode.OK);
    expect(await code(host.command({ case: "firmwareInstall", value: { moduleUid: BAY, fwVersion: 0x000400 } }))).toBe(ResultCode.OK);
    await later(3000);
    expect(await send(0x000200, 0)).toBe(ResultCode.TOO_OLD);
    expect(last("versions")?.modules.find(({ moduleUid }) => String(moduleUid) === String(BAY))).toMatchObject({ oldestAllowed: 0x000300 });
  });

  it("offer a new version on the screen", async () => {
    const { host, device, last } = await connected();
    expect(await code(host.command({ case: "firmwareOffer", value: { fwVersion: 0x000300, hostName: "Studio" } }))).toBe(ResultCode.OK);
    expect(device.offer).toMatchObject({ hostName: "Studio" });
    device.answerOffer(true);
    await later();
    expect(last("firmwareAnswer")).toMatchObject({ fwVersion: 0x000300, accepted: true });
  });

  it("go on with an update when a waiting module is taken out", async () => {
    const { host, device, all } = await connected();
    const image = { case: "firmware" as const, value: { moduleType: ModuleType.STRIP_CHANNEL, fwVersion: 0x000300 } };
    expect(await code(host.transfer(image, new Uint8Array(5000)).done)).toBe(ResultCode.OK);
    const channels = device.inventory.filter((module) => module.type === ModuleType.STRIP_CHANNEL).map((module) => module.uid);
    for (const moduleUid of channels) {
      expect(await code(host.command({ case: "firmwareInstall", value: { moduleUid, fwVersion: 0x000300 } }))).toBe(ResultCode.OK);
    }
    device.detach(channels[1]!);
    const lastOf = (uid?: Uint8Array) => all("firmwareStatus").filter(({ moduleUid }) => String(moduleUid) === String(uid)).at(-1)?.state;
    await later(8000);
    expect(lastOf(channels[1])).toBe(UpdateState.FAILED);
    expect(lastOf(channels[2])).toBe(UpdateState.DONE);
  });
});
