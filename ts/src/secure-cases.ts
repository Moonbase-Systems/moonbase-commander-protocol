import { createCipheriv, createECDH, createHash, hkdfSync } from "node:crypto";
import { protoCases, encodeCase } from "./cases.js";
import { encodeEnvelope, FLAG_RAW, MAX_BODY } from "./envelope.js";
import {
  AppHandshake,
  CablePairing,
  DeviceHandshake,
  importLongTermKey,
  SecureChannel,
  type Credential,
  type Ephemeral,
  type Established,
} from "./secure-core.js";

// The vectors of docs/session.md. Every key here is public and only for tests.

const hex = (text: string): Uint8Array<ArrayBuffer> => new Uint8Array(Buffer.from(text, "hex"));
const label = (text: string): Uint8Array<ArrayBuffer> => new Uint8Array(createHash("sha256").update(text).digest());

/** Key pairs of the test vector in RFC 5903, chapter 8.1, and pairs made from the name of the vector. */
const PRIVATE_KEYS = {
  token: {
    app: hex("c88f01f510d9ac3f70a292daa2316de544e9aab8afe84049c62a9c57862d1433"),
    device: hex("c6ef9c5d78ae012a011164acb397ce2088685d8f06bf9be0b283ab46476bee53"),
  },
  long_term: { app: label("test key long_term app"), device: label("test key long_term device") },
  qr: { app: label("test key qr app"), device: label("test key qr device") },
} as const;

const CABLE_KEYS = { app: label("test key cable app"), device: label("test key cable device") };

export type HandshakeName = keyof typeof PRIVATE_KEYS;
export const HANDSHAKES = Object.keys(PRIVATE_KEYS) as HandshakeName[];

export const TOKEN = hex("000102030405060708090a0b0c0d0e0f");
export const QR_SECRET = hex("f0f1f2f3f4f5f6f7f8f9fafbfcfdfeff");
export const WRONG_TOKEN = hex("000102030405060708090a0b0c0d0e0e");

async function ephemeral(privateBytes: Uint8Array): Promise<Ephemeral> {
  const curve = createECDH("prime256v1");
  curve.setPrivateKey(privateBytes);
  const publicKey = new Uint8Array(curve.getPublicKey());
  const url = (bytes: Uint8Array) => Buffer.from(bytes).toString("base64url");
  const privateKey = await crypto.subtle.importKey(
    "jwk",
    { kty: "EC", crv: "P-256", d: url(privateBytes), x: url(publicKey.subarray(1, 33)), y: url(publicKey.subarray(33)) },
    { name: "ECDH", namedCurve: "P-256" },
    false,
    ["deriveBits"],
  );
  return { privateKey, publicKey };
}

export type Run = {
  appHello: Uint8Array;
  deviceHello: Uint8Array;
  appConfirm: Uint8Array;
  deviceConfirm: Uint8Array;
  app: Established;
  device: Established;
};

/** A whole handshake with the fixed keys of `name`. */
export async function runHandshake(name: HandshakeName, credential: Credential, deviceCredential = credential): Promise<Run> {
  const app = await AppHandshake.start(credential, await ephemeral(PRIVATE_KEYS[name].app));
  const device = DeviceHandshake.receive(app.hello, await ephemeral(PRIVATE_KEYS[name].device));
  const deviceHello = await device.answer(deviceCredential);
  const appConfirm = await app.answer(deviceHello);
  const opened = await device.confirm(appConfirm, true);
  return {
    appHello: app.hello,
    deviceHello,
    appConfirm,
    deviceConfirm: opened.confirmation,
    app: await app.finish(opened.confirmation),
    device: opened,
  };
}

/** The long-term key of the token handshake as bytes: only the vectors need them, a LongTermKey does not give them. */
function longTermBytes(run: Run, privateBytes: Uint8Array, secret: Uint8Array): Uint8Array {
  const curve = createECDH("prime256v1");
  curve.setPrivateKey(privateBytes);
  const shared = curve.computeSecret(run.deviceHello.subarray(2));
  const info = Buffer.concat([Buffer.from("MBS1 LT"), run.appHello, run.deviceHello]);
  return new Uint8Array(hkdfSync("sha256", shared, secret, info, 32));
}

/** One side of the pairing on the cable with its fixed key. */
export async function cableSide(side: "app" | "device"): Promise<CablePairing> {
  return CablePairing.start(side, await ephemeral(CABLE_KEYS[side]));
}

async function cableVectors(): Promise<Record<string, Uint8Array>> {
  const publicKeys = { app: (await cableSide("app")).publicKey, device: (await cableSide("device")).publicKey };
  const curve = createECDH("prime256v1");
  curve.setPrivateKey(CABLE_KEYS.app);
  const info = Buffer.concat([Buffer.from("MBS1 CABLE"), publicKeys.app, publicKeys.device]);
  const key = new Uint8Array(hkdfSync("sha256", curve.computeSecret(publicKeys.device), new Uint8Array(0), info, 32));
  return {
    cable_app_private: CABLE_KEYS.app,
    cable_device_private: CABLE_KEYS.device,
    cable_app_public: publicKeys.app,
    cable_device_public: publicKeys.device,
    cable_long_term_key: key,
    cable_long_term_id: (await importLongTermKey(key)).id,
  };
}

/** One line of frames.txt: a frame that comes to `to`, and what has to happen. */
export type Delivery = {
  to: "app" | "device";
  frame: string;
  result: "ok" | "replay" | "tag" | "format";
  /** Name of the vector with the envelope, for `ok`. */
  envelope?: string;
};

export const DELIVERIES: Delivery[] = [
  { to: "device", frame: "frame_other_session", result: "tag" },
  { to: "device", frame: "frame_app_0", result: "ok", envelope: "ping" },
  { to: "device", frame: "frame_app_0", result: "replay" },
  { to: "device", frame: "frame_app_2", result: "ok", envelope: "settings" },
  { to: "device", frame: "frame_app_1", result: "replay" },
  { to: "device", frame: "frame_app_3_type", result: "format" },
  { to: "device", frame: "frame_app_3_counter", result: "tag" },
  { to: "device", frame: "frame_app_3_content", result: "tag" },
  { to: "device", frame: "frame_app_3_tag", result: "tag" },
  { to: "device", frame: "frame_app_3_cut", result: "tag" },
  { to: "device", frame: "frame_app_3_stub", result: "format" },
  { to: "device", frame: "frame_app_too_long", result: "format" },
  { to: "device", frame: "frame_device_5", result: "tag" },
  { to: "device", frame: "frame_app_end", result: "replay" },
  { to: "device", frame: "frame_app_3", result: "ok", envelope: "session/max_envelope" },
  { to: "device", frame: "frame_app_last", result: "ok", envelope: "ping" },
  { to: "device", frame: "frame_app_end", result: "replay" },
  { to: "device", frame: "frame_app_3", result: "replay" },
  { to: "app", frame: "frame_device_0", result: "ok", envelope: "key_down" },
  { to: "app", frame: "frame_app_1", result: "tag" },
  { to: "app", frame: "frame_device_5", result: "ok", envelope: "session/max_envelope" },
  { to: "app", frame: "frame_device_0", result: "replay" },
];

export const LAST_COUNTER = 0xffff_ffff_ffff_fffen;

function envelopeOf(name: string): Uint8Array {
  const entry = protoCases.find((candidate) => candidate.name === name);
  if (entry === undefined) {
    throw new Error(`no vector ${name}`);
  }
  return encodeCase(entry);
}

function changed(frame: Uint8Array, at: number, bit: number): Uint8Array {
  const out = new Uint8Array(frame);
  const index = at < 0 ? out.length + at : at;
  out[index] = (out[index] ?? 0) ^ bit;
  return out;
}

/** Every file of vectors/session/, by name. */
export async function secureVectorFiles(): Promise<Record<string, Uint8Array>> {
  const token = await runHandshake("token", { auth: "token", secret: TOKEN });
  const longTerm = longTermBytes(token, PRIVATE_KEYS.token.app, TOKEN);
  const longTermKey = await importLongTermKey(longTerm);
  const again = await runHandshake("long_term", { auth: "longTerm", key: longTermKey });
  const qr = await runHandshake("qr", { auth: "qr", secret: QR_SECRET });
  const wrong = await AppHandshake.start({ auth: "token", secret: WRONG_TOKEN }, await ephemeral(PRIVATE_KEYS.token.app));

  const files: Record<string, Uint8Array> = {
    token_secret: TOKEN,
    token_long_term_key: longTerm,
    token_long_term_id: longTermKey.id,
    long_term_secret: longTerm,
    qr_secret: QR_SECRET,
    token_app_confirm_wrong_token: await wrong.answer(token.deviceHello),
    ...(await cableVectors()),
  };
  for (const [name, run] of Object.entries({ token, long_term: again, qr }) as [HandshakeName, Run][]) {
    files[`${name}_app_private`] = PRIVATE_KEYS[name].app;
    files[`${name}_device_private`] = PRIVATE_KEYS[name].device;
    files[`${name}_app_hello`] = run.appHello;
    files[`${name}_device_hello`] = run.deviceHello;
    files[`${name}_app_confirm`] = run.appConfirm;
    files[`${name}_device_confirm`] = run.deviceConfirm;
  }

  const ping = envelopeOf("ping");
  const max = encodeEnvelope(FLAG_RAW, 7, new Uint8Array(MAX_BODY).map((_, index) => index & 0xff));
  const app = token.app.channel;
  files.max_envelope = max;
  files.frame_app_0 = await app.seal(ping);
  files.frame_app_1 = await app.seal(ping);
  files.frame_app_2 = await app.seal(envelopeOf("settings"));
  const third = await app.seal(max);
  files.frame_app_3 = third;
  files.frame_app_3_type = changed(third, 0, 0x01);
  files.frame_app_3_counter = changed(third, 2, 0x01);
  files.frame_app_3_content = changed(third, 1000, 0x10);
  files.frame_app_3_tag = changed(third, -1, 0x80);
  files.frame_app_3_cut = third.slice(0, -1);
  files.frame_app_3_stub = third.slice(0, 32);
  files.frame_other_session = await again.app.channel.seal(ping);
  files.frame_device_0 = await token.device.channel.seal(envelopeOf("key_down"));
  const device = await tokenChannel("device", 5n);
  files.frame_device_5 = await device.seal(max);
  files.frame_app_last = await (await tokenChannel("app", LAST_COUNTER)).seal(ping);
  // Neither a longer envelope nor the last value of the counter can be sent, so node:crypto makes these two.
  files.frame_app_too_long = await sealAnything(token, 4n, new Uint8Array(max.length + 1));
  files.frame_app_end = await sealAnything(token, LAST_COUNTER + 1n, ping);
  return files;
}

/** One side of the token handshake, with a counter other than zero. */
export async function tokenChannel(side: "app" | "device", next: bigint): Promise<SecureChannel> {
  const run = await runHandshake("token", { auth: "token", secret: TOKEN });
  const { tx, rx } = tokenKeys(run);
  const usage = async (bytes: Uint8Array, use: KeyUsage) =>
    crypto.subtle.importKey("raw", new Uint8Array(bytes), "AES-GCM", false, [use]);
  return side === "app"
    ? new SecureChannel("app", await usage(tx, "encrypt"), await usage(rx, "decrypt"), next)
    : new SecureChannel("device", await usage(rx, "encrypt"), await usage(tx, "decrypt"), next);
}

/** Keys of the app in the token handshake, from the HKDF of node:crypto. */
function tokenKeys(run: Run): { tx: Uint8Array; rx: Uint8Array } {
  const curve = createECDH("prime256v1");
  curve.setPrivateKey(PRIVATE_KEYS.token.app);
  const shared = curve.computeSecret(run.deviceHello.subarray(2));
  const info = Buffer.concat([Buffer.from("MBS1 KEYS"), run.appHello, run.deviceHello]);
  const keys = new Uint8Array(hkdfSync("sha256", shared, TOKEN, info, 64));
  return { rx: keys.slice(0, 16), tx: keys.slice(16, 32) };
}

async function sealAnything(run: Run, counter: bigint, content: Uint8Array): Promise<Uint8Array> {
  const header = Buffer.alloc(9);
  header[0] = 0x40;
  header.writeBigUInt64LE(counter, 1);
  const nonce = Buffer.alloc(12);
  nonce.writeUInt32LE(1, 0);
  nonce.writeBigUInt64LE(counter, 4);
  const cipher = createCipheriv("aes-128-gcm", tokenKeys(run).tx, nonce);
  cipher.setAAD(header);
  return new Uint8Array(Buffer.concat([header, cipher.update(content), cipher.final(), cipher.getAuthTag()]));
}

/** frames.txt: receiver, frame, result, envelope or a dash. */
export function deliveryText(): string {
  return DELIVERIES.map((entry) => `${entry.to} ${entry.frame} ${entry.result} ${entry.envelope ?? "-"}\n`).join("");
}
