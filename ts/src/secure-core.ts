import { HEADER_SIZE, MAX_BODY } from "./envelope.js";

// The encrypted session around the envelopes: docs/session.md has every byte. Only WebCrypto primitives.
// secure.ts chooses what the package exports; the rest is here for the tests and for the vector generator.

export const SECURE_VERSION = 1;
export const SECURE_TOKEN_SIZE = 16;
export const SECURE_LONG_TERM_SIZE = 32;
export const SECURE_KEY_ID_SIZE = 8;
const PUBLIC_KEY_SIZE = 65;
const MAC_SIZE = 32;
const TAG_SIZE = 16;
const FRAME_HEADER_SIZE = 9;
export const SECURE_APP_HELLO_SIZE = 3 + SECURE_KEY_ID_SIZE + PUBLIC_KEY_SIZE;
export const SECURE_DEVICE_HELLO_SIZE = 2 + PUBLIC_KEY_SIZE;
export const SECURE_CONFIRM_SIZE = 1 + MAC_SIZE;
/** Bytes that a frame adds to its envelope. */
export const SECURE_OVERHEAD = FRAME_HEADER_SIZE + TAG_SIZE;
const ENVELOPE_MAX = HEADER_SIZE + MAX_BODY;
export const SECURE_FRAME_MAX = SECURE_OVERHEAD + ENVELOPE_MAX;

/** First byte of a message. None of them is 1, the first byte of an envelope in plaintext. */
const Type = { appHello: 0x20, deviceHello: 0x21, appConfirm: 0x22, deviceConfirm: 0x23, frame: 0x40 } as const;
const AUTH_CODE = { token: 1, longTerm: 2, qr: 3 } as const;
const TO_DEVICE = 1;
const TO_APP = 2;
const COUNTER_END = 0xffff_ffff_ffff_ffffn;

type Bytes = Uint8Array<ArrayBuffer>;
type Role = "app" | "device";

export type SecureErrorReason =
  /** The call does not belong to this moment, or the session is closed. */
  | "state"
  /** Type, length, a reserved field or a public key off the curve. */
  | "format"
  | "version"
  /** The other side does not know the secret. */
  | "confirm"
  /** Counter not greater than the last accepted one. */
  | "replay"
  /** Frame changed, or not from this session and direction. */
  | "tag"
  /** Counters used up, the session is closed. */
  | "counter";

export class SecureError extends Error {
  constructor(readonly reason: SecureErrorReason) {
    super(reason);
    this.name = "SecureError";
  }
}

/** The key of a pairing. `key` is not extractable, so a browser can keep it in IndexedDB. */
export type LongTermKey = { id: Uint8Array; key: CryptoKey };

/** What a session is authenticated with: a 16-byte secret, used once, or the key of an earlier pairing. */
export type Credential =
  | { auth: "token" | "qr"; secret: Uint8Array }
  | { auth: "longTerm"; key: LongTermKey };

/** What the app asks the device for. */
export type CredentialRequest = { auth: "token" | "qr" } | { auth: "longTerm"; id: Uint8Array };

/** An open session. `longTerm` is there after a session that began with a token or a QR secret. */
export type Established = { channel: SecureChannel; longTerm?: LongTermKey };

type Keys = { tx: CryptoKey; rx: CryptoKey; confirm: CryptoKey; longTerm?: LongTermKey };

const copy = (bytes: Uint8Array): Bytes => new Uint8Array(bytes);
const ascii = (text: string): Bytes => copy(new TextEncoder().encode(text));

function join(...parts: Uint8Array[]): Bytes {
  const out = new Uint8Array(parts.reduce((length, part) => length + part.length, 0));
  let at = 0;
  for (const part of parts) {
    out.set(part, at);
    at += part.length;
  }
  return out;
}

const HMAC = { name: "HMAC", hash: "SHA-256" };

const hmacKey = (bytes: Bytes, usages: KeyUsage[]): Promise<CryptoKey> =>
  crypto.subtle.importKey("raw", bytes, HMAC, false, usages);

/**
 * HKDF-Expand of RFC 5869. The HKDF of WebCrypto takes the salt only as bytes, and here the salt can be a key that
 * is not extractable. So Extract is one HMAC with that key, and this is the other half.
 */
export async function hkdfExpand(prk: CryptoKey, info: Uint8Array, length: number): Promise<Bytes> {
  const out = new Uint8Array(length);
  let block: Bytes = new Uint8Array(0);
  for (let at = 0, index = 1; at < length; at += MAC_SIZE, index++) {
    const input = join(block, info, new Uint8Array([index]));
    block.fill(0);
    block = new Uint8Array(await crypto.subtle.sign("HMAC", prk, input));
    input.fill(0);
    out.set(block.subarray(0, Math.min(MAC_SIZE, length - at)), at);
  }
  block.fill(0);
  return out;
}

/** HKDF-Extract of RFC 5869: HMAC with the salt as the key. */
export async function hkdfExtract(salt: CryptoKey, input: Bytes): Promise<CryptoKey> {
  const prk = new Uint8Array(await crypto.subtle.sign("HMAC", salt, input));
  const key = await hmacKey(prk, ["sign"]);
  prk.fill(0);
  return key;
}

/** Makes a LongTermKey of 32 bytes. The caller wipes its own copy. */
export async function importLongTermKey(bytes: Uint8Array): Promise<LongTermKey> {
  if (bytes.length !== SECURE_LONG_TERM_SIZE) {
    throw new SecureError("format");
  }
  const own = copy(bytes);
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", own));
  const key = await hmacKey(own, ["sign"]);
  own.fill(0);
  return { id: digest.slice(0, SECURE_KEY_ID_SIZE), key };
}

/** The credential as the salt of HKDF. */
async function saltOf(credential: Credential): Promise<CryptoKey> {
  if (credential.auth === "longTerm") {
    return credential.key.key;
  }
  if (credential.secret.length !== SECURE_TOKEN_SIZE) {
    throw new SecureError("format");
  }
  const own = copy(credential.secret);
  const key = await hmacKey(own, ["sign"]);
  own.fill(0);
  return key;
}

export type Ephemeral = { privateKey: CryptoKey; publicKey: Uint8Array };

export async function makeEphemeral(): Promise<Ephemeral> {
  const pair = await crypto.subtle.generateKey({ name: "ECDH", namedCurve: "P-256" }, false, ["deriveBits"]);
  return { privateKey: pair.privateKey, publicKey: new Uint8Array(await crypto.subtle.exportKey("raw", pair.publicKey)) };
}

/** ECDH. The import refuses a point that is not on the curve. The caller wipes the result. */
async function agree(privateKey: CryptoKey, peerPublicKey: Uint8Array): Promise<Bytes> {
  try {
    const peer = await crypto.subtle.importKey("raw", copy(peerPublicKey), { name: "ECDH", namedCurve: "P-256" }, false, []);
    return new Uint8Array(await crypto.subtle.deriveBits({ name: "ECDH", public: peer }, privateKey, 256));
  } catch {
    throw new SecureError("format");
  }
}

/**
 * The pairing on the cable, on either side: `publicKey` goes to the other one in `PairingOffer`, and `finish` with the
 * key of the other side gives both the same long-term key. The cable is the proof, so there is no secret.
 */
export class CablePairing {
  private constructor(
    private readonly role: Role,
    readonly publicKey: Uint8Array,
    private privateKey: CryptoKey | undefined,
  ) {}

  /** `ephemeral` is only for tests. */
  static async start(role: Role, ephemeral?: Ephemeral): Promise<CablePairing> {
    const own = ephemeral ?? (await makeEphemeral());
    return new CablePairing(role, own.publicKey, own.privateKey);
  }

  /** Once: the private key is gone afterwards. */
  async finish(peerPublicKey: Uint8Array): Promise<LongTermKey> {
    const { privateKey } = this;
    this.privateKey = undefined;
    if (privateKey === undefined) {
      throw new SecureError("state");
    }
    const peer = copy(peerPublicKey);
    if (peer.length !== PUBLIC_KEY_SIZE || peer[0] !== 0x04) {
      throw new SecureError("format");
    }
    const shared = await agree(privateKey, peer);
    const material = await crypto.subtle.importKey("raw", shared, "HKDF", false, ["deriveBits"]);
    shared.fill(0);
    const keys = this.role === "app" ? [this.publicKey, peer] : [peer, this.publicKey];
    const info = join(ascii("MBS1 CABLE"), ...keys);
    const params = { name: "HKDF", hash: "SHA-256", salt: new Uint8Array(0), info };
    const bytes = new Uint8Array(await crypto.subtle.deriveBits(params, material, 8 * SECURE_LONG_TERM_SIZE));
    const key = await importLongTermKey(bytes);
    bytes.fill(0);
    return key;
  }
}

async function deriveKeys(
  role: Role,
  privateKey: CryptoKey,
  peerPublicKey: Uint8Array,
  salt: CryptoKey,
  transcript: Uint8Array,
  pairing: boolean,
): Promise<Keys> {
  const shared = await agree(privateKey, peerPublicKey);
  const prk = await hkdfExtract(salt, shared);
  shared.fill(0);
  const keys = await hkdfExpand(prk, join(ascii("MBS1 KEYS"), transcript), 64);
  const part = async (from: number, to: number, load: (bytes: Bytes) => Promise<CryptoKey>) => {
    const bytes = keys.slice(from, to);
    const key = await load(bytes);
    bytes.fill(0);
    return key;
  };
  const aes = (from: number, usage: KeyUsage) =>
    part(from, from + 16, (bytes) => crypto.subtle.importKey("raw", bytes, "AES-GCM", false, [usage]));
  const isDevice = role === "device";
  const toApp = await aes(0, isDevice ? "encrypt" : "decrypt");
  const toDevice = await aes(16, isDevice ? "decrypt" : "encrypt");
  const confirm = await part(32, 64, (bytes) => hmacKey(bytes, ["sign", "verify"]));
  keys.fill(0);
  let longTerm: LongTermKey | undefined;
  if (pairing) {
    const bytes = await hkdfExpand(prk, join(ascii("MBS1 LT"), transcript), SECURE_LONG_TERM_SIZE);
    longTerm = await importLongTermKey(bytes);
    bytes.fill(0);
  }
  return { tx: isDevice ? toApp : toDevice, rx: isDevice ? toDevice : toApp, confirm, longTerm };
}

/** HMAC input: role, then both hellos. The role keeps one confirmation from serving as the other. */
const confirmInput = (role: Role, transcript: Uint8Array): Bytes => join(ascii(role === "app" ? "A" : "U"), transcript);

async function writeConfirm(role: Role, key: CryptoKey, transcript: Uint8Array): Promise<Uint8Array> {
  const mac = new Uint8Array(await crypto.subtle.sign("HMAC", key, confirmInput(role, transcript)));
  return join(new Uint8Array([role === "app" ? Type.appConfirm : Type.deviceConfirm]), mac);
}

/** `role` is the one that wrote the message. WebCrypto compares in constant time. */
async function checkConfirm(role: Role, key: CryptoKey, transcript: Uint8Array, message: Uint8Array): Promise<void> {
  if (message.length !== SECURE_CONFIRM_SIZE || message[0] !== (role === "app" ? Type.appConfirm : Type.deviceConfirm)) {
    throw new SecureError("format");
  }
  if (!(await crypto.subtle.verify("HMAC", key, copy(message.subarray(1)), confirmInput(role, transcript)))) {
    throw new SecureError("confirm");
  }
}

/** One step at a time and in order. Any error ends the handshake and drops its keys. */
class Steps<S extends string> {
  private busy = false;

  constructor(
    private step: S | "closed",
    private readonly drop: () => void,
  ) {}

  async run<T>(from: S, to: S | "closed", work: () => Promise<T>): Promise<T> {
    if (this.busy || this.step !== from) {
      throw new SecureError("state");
    }
    this.busy = true;
    try {
      const result = await work();
      if (this.step !== from) {
        throw new SecureError("state"); // closed in the meantime
      }
      this.step = to;
      return result;
    } catch (error) {
      this.close();
      throw error;
    } finally {
      this.busy = false;
    }
  }

  close(): void {
    this.step = "closed";
    this.drop();
  }
}

/** The app side: send `hello`, then `answer` the hello of the device, then `finish` with its confirmation. */
export class AppHandshake {
  private readonly steps = new Steps<"answer" | "finish">("answer", () => {
    this.ephemeral = undefined;
    this.salt = undefined;
    this.keys = undefined;
  });
  private transcript: Uint8Array = new Uint8Array(0);
  private keys?: Keys;

  private constructor(
    /** The first message. */
    readonly hello: Uint8Array,
    private ephemeral: Ephemeral | undefined,
    private salt: CryptoKey | undefined,
    private readonly pairing: boolean,
  ) {}

  static async start(credential: Credential, ephemeral: Ephemeral): Promise<AppHandshake> {
    const salt = await saltOf(credential);
    const id = credential.auth === "longTerm" ? credential.key.id : new Uint8Array(SECURE_KEY_ID_SIZE);
    if (id.length !== SECURE_KEY_ID_SIZE) {
      throw new SecureError("format");
    }
    const head = new Uint8Array([Type.appHello, SECURE_VERSION, AUTH_CODE[credential.auth]]);
    return new AppHandshake(join(head, id, ephemeral.publicKey), ephemeral, salt, credential.auth !== "longTerm");
  }

  /** Reads the hello of the device and gives the confirmation of the app. */
  answer(message: Uint8Array): Promise<Uint8Array> {
    return this.steps.run("answer", "finish", async () => {
      const input = copy(message);
      const { ephemeral, salt } = this;
      this.ephemeral = undefined;
      this.salt = undefined;
      if (input.length !== SECURE_DEVICE_HELLO_SIZE || input[0] !== Type.deviceHello) {
        throw new SecureError("format");
      }
      if (input[1] !== SECURE_VERSION) {
        throw new SecureError("version");
      }
      if (input[2] !== 0x04) {
        throw new SecureError("format");
      }
      if (ephemeral === undefined || salt === undefined) {
        throw new SecureError("state");
      }
      this.transcript = join(this.hello, input);
      this.keys = await deriveKeys("app", ephemeral.privateKey, input.subarray(2), salt, this.transcript, this.pairing);
      return writeConfirm("app", this.keys.confirm, this.transcript);
    });
  }

  /** Reads the confirmation of the device and gives the open session. */
  finish(message: Uint8Array): Promise<Established> {
    return this.steps.run("finish", "closed", async () => {
      const { keys } = this;
      this.keys = undefined;
      if (keys === undefined) {
        throw new SecureError("state");
      }
      await checkConfirm("device", keys.confirm, this.transcript, copy(message));
      return { channel: new SecureChannel("app", keys.tx, keys.rx), longTerm: keys.longTerm };
    });
  }

  close(): void {
    this.steps.close();
  }
}

/** The device side: find the credential for `request`, `answer` with it, then `confirm`. */
export class DeviceHandshake {
  private readonly steps = new Steps<"answer" | "confirm">("answer", () => {
    this.ephemeral = undefined;
    this.keys = undefined;
  });
  private transcript: Uint8Array = new Uint8Array(0);
  private keys?: Keys;
  private refused = false;

  private constructor(
    private readonly appHello: Uint8Array,
    readonly request: CredentialRequest,
    private ephemeral: Ephemeral | undefined,
  ) {}

  /** Reads the first message of the app. `ephemeral` is only for tests. */
  static receive(message: Uint8Array, ephemeral?: Ephemeral): DeviceHandshake {
    const hello = copy(message);
    if (hello.length !== SECURE_APP_HELLO_SIZE || hello[0] !== Type.appHello) {
      throw new SecureError("format");
    }
    if (hello[1] !== SECURE_VERSION) {
      throw new SecureError("version");
    }
    const id = hello.slice(3, 3 + SECURE_KEY_ID_SIZE);
    if (hello[3 + SECURE_KEY_ID_SIZE] !== 0x04) {
      throw new SecureError("format");
    }
    if (hello[2] === AUTH_CODE.longTerm) {
      return new DeviceHandshake(hello, { auth: "longTerm", id }, ephemeral);
    }
    if ((hello[2] !== AUTH_CODE.token && hello[2] !== AUTH_CODE.qr) || id.some((byte) => byte !== 0)) {
      throw new SecureError("format");
    }
    return new DeviceHandshake(hello, { auth: hello[2] === AUTH_CODE.token ? "token" : "qr" }, ephemeral);
  }

  /**
   * Gives the hello of the device. Without a valid credential pass undefined: the answer looks the same and the
   * confirmation then fails, so the app does not learn which pairings exist.
   */
  answer(credential: Credential | undefined): Promise<Uint8Array> {
    return this.steps.run("answer", "confirm", async () => {
      if (credential !== undefined && credential.auth !== this.request.auth) {
        throw new SecureError("format");
      }
      const pairing = this.request.auth !== "longTerm";
      const own = this.ephemeral ?? (await makeEphemeral());
      this.ephemeral = undefined;
      this.refused = credential === undefined;
      const salt =
        credential === undefined
          ? await hmacKey(crypto.getRandomValues(new Uint8Array(SECURE_LONG_TERM_SIZE)), ["sign"])
          : await saltOf(credential);
      const hello = join(new Uint8Array([Type.deviceHello, SECURE_VERSION]), own.publicKey);
      this.transcript = join(this.appHello, hello);
      const peer = this.appHello.subarray(3 + SECURE_KEY_ID_SIZE);
      this.keys = await deriveKeys("device", own.privateKey, peer, salt, this.transcript, pairing);
      return hello;
    });
  }

  /**
   * Checks the confirmation of the app. Send `confirmation`, then the session is open. `stillValid` tells whether the
   * credential is valid now. The caller invalidates a token or a QR secret after this call, whatever the result.
   */
  confirm(message: Uint8Array, stillValid: boolean): Promise<Established & { confirmation: Uint8Array }> {
    return this.steps.run("confirm", "closed", async () => {
      const { keys } = this;
      this.keys = undefined;
      if (keys === undefined) {
        throw new SecureError("state");
      }
      await checkConfirm("app", keys.confirm, this.transcript, copy(message));
      if (this.refused || !stillValid) {
        throw new SecureError("confirm");
      }
      const confirmation = await writeConfirm("device", keys.confirm, this.transcript);
      return { confirmation, channel: new SecureChannel("device", keys.tx, keys.rx), longTerm: keys.longTerm };
    });
  }

  close(): void {
    this.steps.close();
  }
}

export type OpenResult = { ok: true; envelope: Uint8Array } | { ok: false; error: SecureErrorReason };

function nonceOf(direction: number, counter: bigint): Bytes {
  const nonce = new Uint8Array(12);
  const view = new DataView(nonce.buffer);
  view.setUint32(0, direction, true);
  view.setBigUint64(4, counter, true);
  return nonce;
}

/**
 * An open session. Each frame carries one whole envelope. Close it with the transport: a new connection needs a new
 * handshake.
 */
export class SecureChannel {
  private keys?: { tx: CryptoKey; rx: CryptoKey };
  private received = 0n;
  // WebCrypto is asynchronous. One frame at a time in each direction keeps the frames in the order of the calls, and
  // keeps two copies of one frame from both passing the counter.
  private sealing: Promise<unknown> = Promise.resolve();
  private opening: Promise<unknown> = Promise.resolve();

  /** `next` other than zero is only for tests. */
  constructor(
    private readonly role: Role,
    tx: CryptoKey,
    rx: CryptoKey,
    private next = 0n,
  ) {
    this.keys = { tx, rx };
  }

  get isOpen(): boolean {
    return this.keys !== undefined;
  }

  /** Encrypts one envelope. Send the frames in the order of the calls. */
  seal(envelope: Uint8Array): Promise<Uint8Array> {
    const content = copy(envelope);
    const work = this.sealing.then(() => this.sealNow(content));
    this.sealing = work.catch(() => {});
    return work;
  }

  /** Checks and decrypts one frame. Drop a refused frame without an answer, the session goes on. */
  open(frame: Uint8Array): Promise<OpenResult> {
    const input = copy(frame);
    const work = this.opening.then(() => this.openNow(input));
    this.opening = work.catch(() => {});
    return work;
  }

  close(): void {
    this.keys = undefined;
  }

  private async sealNow(content: Bytes): Promise<Uint8Array> {
    if (this.keys === undefined) {
      throw new SecureError("state");
    }
    if (content.length < HEADER_SIZE || content.length > ENVELOPE_MAX) {
      throw new SecureError("format");
    }
    if (this.next === COUNTER_END) {
      this.close();
      throw new SecureError("counter");
    }
    // Taken before the encryption: after an error the counter is skipped, never used again.
    const counter = this.next++;
    const header = new Uint8Array(FRAME_HEADER_SIZE);
    header[0] = Type.frame;
    new DataView(header.buffer).setBigUint64(1, counter, true);
    const iv = nonceOf(this.role === "app" ? TO_DEVICE : TO_APP, counter);
    const sealed = await crypto.subtle.encrypt(
      { name: "AES-GCM", iv, additionalData: header, tagLength: 8 * TAG_SIZE },
      this.keys.tx,
      content,
    );
    content.fill(0);
    return join(header, new Uint8Array(sealed));
  }

  private async openNow(frame: Bytes): Promise<OpenResult> {
    if (this.keys === undefined) {
      return { ok: false, error: "state" };
    }
    if (frame.length < SECURE_OVERHEAD + HEADER_SIZE || frame.length > SECURE_FRAME_MAX || frame[0] !== Type.frame) {
      return { ok: false, error: "format" };
    }
    const counter = new DataView(frame.buffer).getBigUint64(1, true);
    if (counter < this.received || counter === COUNTER_END) {
      return { ok: false, error: "replay" };
    }
    let envelope: Uint8Array;
    try {
      envelope = new Uint8Array(
        await crypto.subtle.decrypt(
          {
            name: "AES-GCM",
            iv: nonceOf(this.role === "app" ? TO_APP : TO_DEVICE, counter),
            additionalData: frame.slice(0, FRAME_HEADER_SIZE),
            tagLength: 8 * TAG_SIZE,
          },
          this.keys.rx,
          frame.slice(FRAME_HEADER_SIZE),
        ),
      );
    } catch {
      return { ok: false, error: "tag" };
    }
    if (!this.isOpen) {
      return { ok: false, error: "state" };
    }
    // Only a good tag moves the counter, or one forged frame would block all the later ones.
    this.received = counter + 1n;
    return { ok: true, envelope };
  }
}
