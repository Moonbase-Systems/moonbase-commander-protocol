import {
  proveRecovery,
  provePairing,
  proveTrust,
  ResultCode,
  serviceMessage,
  type LongTermKey,
  type Unlock,
  type UnlockChallenge,
} from "../index.js";
import { uidText } from "./kit.js";

const FREE_TRIES = 5;
const FIRST_PAUSE_MS = 30_000;
const LONGEST_PAUSE_MS = 900_000;
const ECDSA = { name: "ECDSA", namedCurve: "P-256", hash: "SHA-256" };

const random = (length: number) => crypto.getRandomValues(new Uint8Array(length));
const same = (left?: Uint8Array, right?: Uint8Array) =>
  left !== undefined && right !== undefined && left.length === right.length && left.every((byte, at) => byte === right[at]);

/** The ways out of the shop mode and of the lock for a host: docs/unlock.md. */
export class VirtualUnlock {
  /** As the device has shown it, eight digits. */
  recoveryCode?: string;
  /** Public key of the service codes, 65 bytes. Without it the device takes none. */
  serviceKey?: Uint8Array<ArrayBuffer>;

  private readonly salt = random(16);
  private serviceNonce = random(5);
  private nonce?: Uint8Array;
  private wrong = 0;
  private pausedUntil = 0;

  constructor(
    private readonly uid: () => Uint8Array,
    private readonly pairing: (id: string) => LongTermKey | undefined,
  ) {}

  private get pauseS(): number {
    return Math.ceil(Math.max(0, this.pausedUntil - Date.now()) / 1000);
  }

  challenge(): Omit<UnlockChallenge, "$typeName"> {
    this.nonce = random(16);
    return { nonce: this.nonce, salt: this.salt, serviceNonce: this.serviceNonce, pauseS: this.pauseS };
  }

  disconnected(): void {
    this.nonce = undefined;
  }

  async check({ proof, keepLock }: Unlock): Promise<{ code: ResultCode; detail?: number }> {
    const { nonce, serviceNonce, salt } = this;
    this.nonce = undefined;
    if (nonce === undefined) {
      return { code: ResultCode.NOT_ALLOWED };
    }
    const challenge = { nonce, salt, serviceNonce, pauseS: 0 } as UnlockChallenge;
    const answer = (right: boolean) => ({ code: right ? ResultCode.OK : ResultCode.BAD_VALUE });
    if (keepLock && proof.case !== "pairing") {
      return { code: ResultCode.BAD_VALUE };
    }
    switch (proof.case) {
      case "pairing": {
        const key = this.pairing(uidText(proof.value.pairingId));
        if (key === undefined) {
          return { code: ResultCode.NOT_FOUND };
        }
        const { proof: own } = await (keepLock ? proveTrust : provePairing)(this.uid(), challenge, key);
        return answer(own?.case === "pairing" && same(own.value.mac, proof.value.mac));
      }
      case "recovery":
        return this.checkRecovery(challenge, proof.value);
      case "service": {
        if (this.serviceKey === undefined) {
          return { code: ResultCode.NOT_ALLOWED };
        }
        const key = await crypto.subtle.importKey("raw", this.serviceKey, ECDSA, false, ["verify"]);
        const signature = new Uint8Array(proof.value);
        const right = await crypto.subtle.verify(ECDSA, key, signature, serviceMessage(this.uid(), serviceNonce));
        this.serviceNonce = right ? random(5) : this.serviceNonce;
        return answer(right);
      }
      default:
        return answer(false);
    }
  }

  private async checkRecovery(challenge: UnlockChallenge, mac: Uint8Array) {
    if (this.pauseS > 0) {
      return { code: ResultCode.BUSY, detail: this.pauseS };
    }
    if (this.recoveryCode !== undefined) {
      const { proof } = await proveRecovery(this.uid(), challenge, this.recoveryCode);
      if (proof?.case === "recovery" && same(proof.value, mac)) {
        this.wrong = 0;
        return { code: ResultCode.OK };
      }
    }
    this.wrong++;
    if (this.wrong >= FREE_TRIES) {
      this.pausedUntil = Date.now() + Math.min(LONGEST_PAUSE_MS, FIRST_PAUSE_MS * 2 ** (this.wrong - FREE_TRIES));
    }
    return { code: ResultCode.BAD_VALUE };
  }
}
