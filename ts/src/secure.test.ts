import { hkdfSync } from "node:crypto";
import { readdirSync, readFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { describe, expect, it } from "vitest";
import {
  cableSide,
  DELIVERIES,
  deliveryText,
  HANDSHAKES,
  LAST_COUNTER,
  QR_SECRET,
  runHandshake,
  secureVectorFiles,
  TOKEN,
  tokenChannel,
  WRONG_TOKEN,
} from "./secure-cases.js";
import { hkdfExpand, hkdfExtract, type AppHandshake, type DeviceHandshake, type SecureChannel } from "./secure-core.js";
import * as published from "./index.js";
import { importLongTermKey, receiveAppHello, startAppHandshake, startCablePairing, type Credential, type SecureErrorReason } from "./index.js";

const vectors = resolve(dirname(fileURLToPath(import.meta.url)), "../../vectors");
const read = (name: string): Uint8Array => new Uint8Array(readFileSync(resolve(vectors, `${name}.bin`)));
const load = (name: string): Uint8Array => read(`session/${name}`);
const hex = (bytes: Uint8Array): string => Buffer.from(bytes).toString("hex");
const token: Credential = { auth: "token", secret: TOKEN };

const refuses = (work: Promise<unknown>, reason: SecureErrorReason) => expect(work).rejects.toMatchObject({ reason });

function flipped(bytes: Uint8Array, at: number, bit = 1): Uint8Array {
  const out = new Uint8Array(bytes);
  out[at] = (out[at] ?? 0) ^ bit;
  return out;
}

/** Both sides with fresh keys, up to the confirmation of the app. */
async function meet(
  appCredential: Credential = token,
  deviceCredential: Credential | undefined = appCredential,
): Promise<{ app: AppHandshake; device: DeviceHandshake; confirmation: Uint8Array }> {
  const app = await startAppHandshake(appCredential);
  const device = receiveAppHello(app.hello);
  return { app, device, confirmation: await app.answer(await device.answer(deviceCredential)) };
}

async function connect(): Promise<{ app: SecureChannel; device: SecureChannel }> {
  const { app, device, confirmation } = await meet();
  const opened = await device.confirm(confirmation, true);
  return { app: (await app.finish(opened.confirmation)).channel, device: opened.channel };
}

describe("pairing on the cable", () => {
  it("gives both sides the key of the vectors", async () => {
    const [app, device] = [await cableSide("app"), await cableSide("device")];
    expect(hex(app.publicKey)).toBe(hex(load("cable_app_public")));
    expect(hex((await app.finish(device.publicKey)).id)).toBe(hex(load("cable_long_term_id")));
    expect(hex((await device.finish(app.publicKey)).id)).toBe(hex(load("cable_long_term_id")));
  });

  it("gives a key that opens a session", async () => {
    const [app, device] = [await startCablePairing("app"), await startCablePairing("device")];
    const [appKey, deviceKey] = [await app.finish(device.publicKey), await device.finish(app.publicKey)];
    expect(appKey.key.extractable).toBe(false);
    const met = await meet({ auth: "longTerm", key: appKey }, { auth: "longTerm", key: deviceKey });
    await met.app.finish((await met.device.confirm(met.confirmation, true)).confirmation);
  });

  it("works once and only with a key on the curve", async () => {
    const good = load("cable_device_public");
    const app = await startCablePairing("app");
    await app.finish(good);
    await refuses(app.finish(good), "state");
    for (const bad of [good.slice(0, 64), flipped(good, 0, 6), flipped(good, 40)]) {
      await refuses((await startCablePairing("app")).finish(bad), "format");
    }
  });

  it("gives another key when the offers were changed on the way", async () => {
    const [app, device, between] = [await startCablePairing("app"), await startCablePairing("device"), await startCablePairing("app")];
    expect(hex((await app.finish(between.publicKey)).id)).not.toBe(hex((await device.finish(between.publicKey)).id));
  });
});

describe("session vectors", () => {
  it("are the committed files, no more and no less", async () => {
    const files = await secureVectorFiles();
    for (const [name, bytes] of Object.entries(files)) {
      expect(hex(load(name)), name).toBe(hex(bytes));
    }
    const names = [...Object.keys(files).map((name) => `${name}.bin`), "frames.txt"];
    expect(readdirSync(resolve(vectors, "session")).sort()).toEqual(names.sort());
    expect(readFileSync(resolve(vectors, "session/frames.txt"), "utf8")).toBe(deliveryText());
  });

  it("give the same long-term key on both sides", async () => {
    const run = await runHandshake("token", token);
    expect(hex(run.app.longTerm?.id ?? new Uint8Array())).toBe(hex(load("token_long_term_id")));
    expect(hex(run.device.longTerm?.id ?? new Uint8Array())).toBe(hex(load("token_long_term_id")));
    const key = await importLongTermKey(load("token_long_term_key"));
    const again = await runHandshake("long_term", { auth: "longTerm", key }, { auth: "longTerm", key: run.device.longTerm! });
    expect(again.app.longTerm).toBeUndefined();
    expect(hex(again.deviceConfirm)).toBe(hex(load("long_term_device_confirm")));
    expect(HANDSHAKES).toEqual(["token", "long_term", "qr"]);
  });

  it("are received as frames.txt says", async () => {
    const sides = { app: await tokenChannel("app", 0n), device: await tokenChannel("device", 0n) };
    for (const [index, { to, frame, result, envelope }] of DELIVERIES.entries()) {
      const opened = await sides[to].open(load(frame));
      const where = `${index}: ${frame} to ${to}`;
      expect(opened.ok ? "ok" : opened.error, where).toBe(result);
      expect(opened.ok ? hex(opened.envelope) : "", where).toBe(envelope === undefined ? "" : hex(read(envelope)));
    }
  });
});

describe("key derivation", () => {
  it("is HKDF-SHA-256 of RFC 5869", async () => {
    const salt = await crypto.subtle.importKey(
      "raw",
      Uint8Array.from({ length: 13 }, (_, index) => index),
      { name: "HMAC", hash: "SHA-256" },
      false,
      ["sign"],
    );
    const prk = await hkdfExtract(salt, new Uint8Array(22).fill(0x0b));
    const info = Uint8Array.from({ length: 10 }, (_, index) => 0xf0 + index);
    expect(hex(await hkdfExpand(prk, info, 42))).toBe(
      "3cb25f25faacd57a90434f64d0362f2a2d2d0a90cf1a5a4c5db02d56ecc4c5bf34007208d5b887185865",
    );
  });

  it("agrees with another HKDF for every length", async () => {
    const saltBytes = crypto.getRandomValues(new Uint8Array(32));
    const input = crypto.getRandomValues(new Uint8Array(32));
    const info = crypto.getRandomValues(new Uint8Array(150));
    const salt = await crypto.subtle.importKey("raw", saltBytes, { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
    const prk = await hkdfExtract(salt, input);
    for (const length of [1, 16, 31, 32, 33, 64, 100]) {
      expect(hex(await hkdfExpand(prk, info, length))).toBe(
        hex(new Uint8Array(hkdfSync("sha256", input, saltBytes, info, length))),
      );
    }
  });

  it("keeps the long-term key out of reach of the page", async () => {
    const key = await importLongTermKey(load("token_long_term_key"));
    expect(key.key.extractable).toBe(false);
    await expect(crypto.subtle.exportKey("raw", key.key)).rejects.toThrow();
    await refuses(importLongTermKey(new Uint8Array(16)), "format");
  });
});

describe("handshake", () => {
  it("opens a session with fresh keys each time, for every kind of secret", async () => {
    const pairing = await meet();
    const opened = await pairing.device.confirm(pairing.confirmation, true);
    const key = (await pairing.app.finish(opened.confirmation)).longTerm!;
    const hellos = new Set<string>();
    for (const credential of [token, { auth: "qr", secret: QR_SECRET }, { auth: "longTerm", key }] as Credential[]) {
      const { app, device, confirmation } = await meet(credential);
      const done = await device.confirm(confirmation, true);
      const { channel } = await app.finish(done.confirmation);
      expect(await done.channel.open(await channel.seal(read("ping")))).toEqual({ ok: true, envelope: read("ping") });
      hellos.add(hex(app.hello.subarray(11)));
    }
    expect(hellos.size).toBe(3);
  });

  it("refuses a wrong token", async () => {
    const { device, confirmation } = await meet({ auth: "token", secret: WRONG_TOKEN }, token);
    await refuses(device.confirm(confirmation, true), "confirm");
    await refuses(device.confirm(confirmation, true), "state");
    const fixed = receiveAppHello(load("token_app_hello"));
    await fixed.answer(token);
    await refuses(fixed.confirm(load("token_app_confirm_wrong_token"), true), "confirm");
  });

  it("refuses an unknown pairing and a token that expired in the meantime, with the same answer", async () => {
    const key = await importLongTermKey(load("token_long_term_key"));
    const app = await startAppHandshake({ auth: "longTerm", key });
    const unknown = receiveAppHello(app.hello);
    expect(unknown.request).toEqual({ auth: "longTerm", id: key.id });
    const hello = await unknown.answer(undefined);
    expect(hello.length).toBe(published.SECURE_DEVICE_HELLO_SIZE);
    await refuses(unknown.confirm(await app.answer(hello), true), "confirm");
    const late = await meet();
    await refuses(late.device.confirm(late.confirmation, false), "confirm");
  });

  it("refuses a device that does not know the secret", async () => {
    const { app, confirmation } = await meet();
    // The confirmation of the app, sent back, is not one of the device.
    const reflected = new Uint8Array(confirmation);
    reflected[0] = 0x23;
    await refuses(app.finish(reflected), "confirm");
  });

  it("refuses every changed bit of the hellos and the confirmations", async () => {
    for (const at of [0, 1, 2, 5, 11, 12, 75]) {
      const app = await startAppHandshake(token);
      const work = (async () => {
        const device = receiveAppHello(flipped(app.hello, at));
        const confirmation = await app.answer(await device.answer(device.request.auth === "token" ? token : undefined));
        return device.confirm(confirmation, true);
      })();
      await expect(work, `app hello ${at}`).rejects.toBeInstanceOf(published.SecureError);
    }
    for (const at of [0, 1, 2, 3, 66]) {
      const app = await startAppHandshake(token);
      const device = receiveAppHello(app.hello);
      const hello = flipped(await device.answer(token), at);
      const work = (async () => device.confirm(await app.answer(hello), true))();
      await expect(work, `device hello ${at}`).rejects.toBeInstanceOf(published.SecureError);
    }
    for (const at of [0, 1, 32]) {
      const { device, confirmation } = await meet();
      await refuses(device.confirm(flipped(confirmation, at), true), at === 0 ? "format" : "confirm");
      const other = await meet();
      const opened = await other.device.confirm(other.confirmation, true);
      await refuses(other.app.finish(flipped(opened.confirmation, at)), at === 0 ? "format" : "confirm");
    }
  });

  it("refuses cut and lengthened messages, another version and a point off the curve", async () => {
    const hello = load("token_app_hello");
    for (const bad of [new Uint8Array(0), hello.subarray(0, 75), new Uint8Array([...hello, 0]), read("ping")]) {
      expect(() => receiveAppHello(bad)).toThrow("format");
    }
    const newer = new Uint8Array(hello);
    newer[1] = 2;
    expect(() => receiveAppHello(newer)).toThrow("version");
    const off = receiveAppHello(flipped(hello, 75));
    await refuses(off.answer(token), "format");
    for (const length of [0, 66, 68]) {
      const app = await startAppHandshake(token);
      const message = new Uint8Array(length);
      message.set(load("token_device_hello").subarray(0, length));
      await refuses(app.answer(message), "format");
    }
    const { device, confirmation } = await meet();
    await refuses(device.confirm(confirmation.subarray(0, 32), true), "format");
  });

  it("goes only forward, and an error ends it", async () => {
    const app = await startAppHandshake(token);
    await refuses(app.finish(load("token_device_confirm")), "state");
    const device = receiveAppHello(app.hello);
    await refuses(device.confirm(load("token_app_confirm"), true), "state");
    const first = await meet();
    await refuses(first.app.answer(load("token_device_hello")), "state");
    const twice = receiveAppHello(app.hello);
    const answers = await Promise.allSettled([twice.answer(token), twice.answer(token)]);
    expect(answers.map((answer) => answer.status)).toEqual(["fulfilled", "rejected"]);
    const closed = await startAppHandshake(token);
    closed.close();
    await refuses(closed.answer(load("token_device_hello")), "state");
    await refuses(startAppHandshake({ auth: "token", secret: new Uint8Array(15) }), "format");
  });

  it("does not take a recorded confirmation in a new handshake", async () => {
    const old = await meet();
    const device = receiveAppHello(old.app.hello);
    await device.answer(token);
    await refuses(device.confirm(old.confirmation, true), "confirm");
  });
});

describe("frames", () => {
  it("never show the envelope and never repeat", async () => {
    const { app } = await connect();
    const envelope = read("wifi_join");
    const [one, two] = [await app.seal(envelope), await app.seal(envelope)];
    const body = hex(envelope.subarray(8, 24));
    expect(hex(one)).not.toContain(body);
    expect(hex(one.subarray(9))).not.toBe(hex(two.subarray(9)));
    expect(one.length).toBe(envelope.length + published.SECURE_OVERHEAD);
  });

  it("refuse every flipped bit, and the session goes on", async () => {
    const { app, device } = await connect();
    const frame = await app.seal(read("ping"));
    for (let at = 0; at < frame.length; at++) {
      for (let bit = 0; bit < 8; bit++) {
        expect((await device.open(flipped(frame, at, 1 << bit))).ok, `${at}.${bit}`).toBe(false);
      }
    }
    for (let length = 0; length < frame.length; length++) {
      expect((await device.open(frame.subarray(0, length))).ok, `cut to ${length}`).toBe(false);
    }
    expect((await device.open(frame)).ok).toBe(true);
  });

  it("are accepted once, also when both copies come at the same time", async () => {
    const { app, device } = await connect();
    const frame = await app.seal(read("ping"));
    const results = await Promise.all([device.open(frame), device.open(frame)]);
    expect(results.map((result) => result.ok)).toEqual([true, false]);
  });

  it("keep the order of the calls", async () => {
    const { app, device } = await connect();
    const names = ["transfer_still", "ping", "key_down", "settings"];
    const frames = await Promise.all([load("max_envelope"), ...names.map(read)].map((envelope) => app.seal(envelope)));
    expect(frames.map((frame) => frame[1])).toEqual([0, 1, 2, 3, 4]);
    const results = await Promise.all(frames.map((frame) => device.open(frame)));
    expect(results.every((result) => result.ok)).toBe(true);
  });

  it("of an earlier session are refused in the next one", async () => {
    const [first, second] = [await connect(), await connect()];
    const frame = await first.app.seal(read("ping"));
    expect(await second.device.open(frame)).toEqual({ ok: false, error: "tag" });
  });

  it("end with the counter", async () => {
    const app = await tokenChannel("app", LAST_COUNTER);
    expect(hex(await app.seal(read("ping")))).toBe(hex(load("frame_app_last")));
    await refuses(app.seal(read("ping")), "counter");
    expect(app.isOpen).toBe(false);
    await refuses(app.seal(read("ping")), "state");
  });

  it("stop with the session, and carry only an envelope", async () => {
    const { app, device } = await connect();
    await refuses(app.seal(new Uint8Array(7)), "format");
    await refuses(app.seal(new Uint8Array(4105)), "format");
    const frame = await app.seal(read("ping"));
    expect(frame[1]).toBe(0);
    const pending = device.open(frame);
    device.close();
    expect(await pending).toEqual({ ok: false, error: "state" });
    await refuses(device.seal(read("ping")), "state");
  });
});

it("the package does not export the parts for tests", () => {
  for (const name of ["SecureChannel", "AppHandshake", "DeviceHandshake", "makeEphemeral", "hkdfExpand"]) {
    expect(published).not.toHaveProperty(name);
  }
});
