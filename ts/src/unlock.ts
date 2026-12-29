import type { MessageInitShape } from "@bufbuild/protobuf";
import type { UnlockChallenge, UnlockSchema } from "./gen/protocol_pb.js";
import type { LongTermKey } from "./secure.js";

// The ways out of the shop mode and of the lock of the device without their codes: docs/unlock.md. The device checks the proof.

export const RECOVERY_CODE_DIGITS = 8;
export const SERVICE_ANSWER_SIZE = 64;
const UID_SIZE = 8;
const NONCE_SIZE = 16;
const SERVICE_NONCE_SIZE = 5;
const RECOVERY_KIND = 1;
const ALPHABET = "0123456789ABCDEFGHJKMNPQRSTVWXYZ";
const HMAC = { name: "HMAC", hash: "SHA-256" };

type Bytes = Uint8Array<ArrayBuffer>;
type Proof = MessageInitShape<typeof UnlockSchema>;

export class UnlockError extends Error {
  constructor(readonly reason: "challenge" | "code") {
    super(reason);
    this.name = "UnlockError";
  }
}

function message(text: string, uid: Uint8Array, nonce: Uint8Array, nonceSize: number): Bytes {
  if (uid.length !== UID_SIZE || nonce.length !== nonceSize) {
    throw new UnlockError("challenge");
  }
  return new Uint8Array([...new TextEncoder().encode(text), ...uid, ...nonce]);
}

async function prove(key: CryptoKey, uid: Uint8Array, nonce: Uint8Array, text = "MBS1 UNLOCK"): Promise<Bytes> {
  return new Uint8Array(await crypto.subtle.sign("HMAC", key, message(text, uid, nonce, NONCE_SIZE)));
}

/** The proof of an app that is paired with the device. `uid` is the one of Hello. */
export async function provePairing(uid: Uint8Array, challenge: UnlockChallenge, pairing: LongTermKey): Promise<Proof> {
  const mac = await prove(pairing.key, uid, challenge.nonce);
  return { proof: { case: "pairing", value: { pairingId: new Uint8Array(pairing.id), mac } } };
}

/** The proof of the recovery code: eight digits, with any spaces and dashes. The code itself is not in it. */
export async function proveRecovery(uid: Uint8Array, challenge: UnlockChallenge, code: string): Promise<Proof> {
  const digits = code.replace(/[\s-]/g, "");
  if (!/^[0-9]{8}$/.test(digits)) {
    throw new UnlockError("code");
  }
  const text = new Uint8Array(challenge.salt.length + 5);
  text.set(challenge.salt);
  text[challenge.salt.length] = RECOVERY_KIND;
  new DataView(text.buffer).setUint32(challenge.salt.length + 1, Number(digits), true);
  const hash = await crypto.subtle.digest("SHA-256", text);
  const key = await crypto.subtle.importKey("raw", hash, HMAC, false, ["sign"]);
  return { proof: { case: "recovery", value: await prove(key, uid, challenge.nonce) } };
}

/** The same proof to work with a locked device: its lock stays. */
export async function proveTrust(uid: Uint8Array, challenge: UnlockChallenge, pairing: LongTermKey): Promise<Proof> {
  const mac = await prove(pairing.key, uid, challenge.nonce, "MBS1 TRUST");
  return { proof: { case: "pairing", value: { pairingId: new Uint8Array(pairing.id), mac } }, keepLock: true };
}

/** The answer of Moonbase to the service challenge, as it was pasted. */
export function readServiceAnswer(text: string): Proof {
  const compact = text.replace(/\s/g, "");
  if (!/^[A-Za-z0-9_-]{86}$/.test(compact)) {
    throw new UnlockError("code");
  }
  const binary = atob(compact.replace(/-/g, "+").replace(/_/g, "/"));
  return { proof: { case: "service", value: Uint8Array.from(binary, (char) => char.charCodeAt(0)) } };
}

/** What Moonbase signs. */
export const serviceMessage = (uid: Uint8Array, serviceNonce: Uint8Array): Bytes =>
  message("MBS1 SERVICE", uid, serviceNonce, SERVICE_NONCE_SIZE);

const inFours = (text: string) => text.replace(/.{4}(?=.)/g, "$&-");

/** The challenge as the device shows it. */
export function serviceChallengeText(uid: Uint8Array, serviceNonce: Uint8Array): string {
  serviceMessage(uid, serviceNonce); // the lengths
  const serial = Array.from(uid, (byte) => byte.toString(16).padStart(2, "0")).join("").toUpperCase();
  const bits = Array.from(serviceNonce, (byte) => byte.toString(2).padStart(8, "0")).join("");
  const code = bits.replace(/.{5}/g, (five) => ALPHABET.charAt(Number.parseInt(five, 2)));
  return `MOONBASE SERVICE\nSN ${inFours(serial)}\nKOD ${inFours(code)}`;
}
