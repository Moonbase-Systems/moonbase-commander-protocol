import { create } from "@bufbuild/protobuf";
import { UnlockChallengeSchema, type UnlockChallenge } from "./gen/protocol_pb.js";
import { importLongTermKey } from "./secure.js";
import { proveRecovery, provePairing, proveTrust, serviceChallengeText } from "./unlock.js";

// Fixed numbers for the tests. The key of the service signature was thrown away.

const bytes = (hex: string) => Uint8Array.from(hex.match(/../g) ?? [], (byte) => Number.parseInt(byte, 16));

export const unlockTestUid = bytes("e66138a407c291b3");
export const unlockTestCode = "40719925";
export const unlockTestPairingKey = Uint8Array.from({ length: 32 }, (_, index) => index * 3 + 1);
export const unlockTestChallenge: UnlockChallenge = create(UnlockChallengeSchema, {
  nonce: Uint8Array.from({ length: 16 }, (_, index) => 0x10 + index),
  salt: Uint8Array.from({ length: 16 }, (_, index) => 0x80 + index),
  serviceNonce: bytes("3dc56c9e4d"),
});
export const unlockTestServiceKey = bytes("04e471abf20cf5e1d01ebdfdc257938fa78f302f9445db2fc77b57c37dfc07ede272cedda38efe2244a14cbd3d6c8db2c643f391f95c4a1becf50ebedbcc4011c0");
export const unlockTestServiceAnswer = "VgLv3zHr1cThL4tphlP0rXPFw0dMPGCI28kzjoy0qq8XJl3wDVMVg-42hsI354dz6r3Ao58jpwW-JAmgZ6E60A";

/** Every file of vectors/unlock/, with the extension */
export async function unlockVectorFiles(): Promise<Record<string, Uint8Array>> {
  const key = await importLongTermKey(unlockTestPairingKey);
  const pairing = await provePairing(unlockTestUid, unlockTestChallenge, key);
  const trust = await proveTrust(unlockTestUid, unlockTestChallenge, key);
  const recovery = await proveRecovery(unlockTestUid, unlockTestChallenge, unlockTestCode);
  if (pairing.proof?.case !== "pairing" || trust.proof?.case !== "pairing" || recovery.proof?.case !== "recovery") {
    throw new Error("wrong proof");
  }
  const text = (value: string) => new TextEncoder().encode(value);
  return {
    "uid.bin": unlockTestUid,
    "nonce.bin": unlockTestChallenge.nonce,
    "salt.bin": unlockTestChallenge.salt,
    "service_nonce.bin": unlockTestChallenge.serviceNonce,
    "pairing_key.bin": unlockTestPairingKey,
    "pairing_mac.bin": pairing.proof.value.mac as Uint8Array,
    "trust_mac.bin": trust.proof.value.mac as Uint8Array,
    "recovery_code.txt": text(unlockTestCode),
    "recovery_mac.bin": recovery.proof.value as Uint8Array,
    "service_public_key.bin": unlockTestServiceKey,
    "service_answer.txt": text(unlockTestServiceAnswer),
    "service_challenge.txt": text(serviceChallengeText(unlockTestUid, unlockTestChallenge.serviceNonce)),
  };
}
