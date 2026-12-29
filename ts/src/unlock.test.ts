import { describe, expect, it } from "vitest";
import { importLongTermKey } from "./secure.js";
import { proveRecovery, provePairing, proveTrust, readServiceAnswer, serviceChallengeText, serviceMessage, UnlockError } from "./unlock.js";
import {
  unlockTestChallenge as challenge,
  unlockTestCode,
  unlockTestPairingKey,
  unlockTestServiceAnswer,
  unlockTestServiceKey,
  unlockTestUid as uid,
} from "./unlock-cases.js";

describe("the proofs that end the shop mode", () => {
  it("depend on the device, the challenge and the secret", async () => {
    const key = await importLongTermKey(unlockTestPairingKey);
    const proof = await provePairing(uid, challenge, key);
    const others = await Promise.all([
      provePairing(uid.map((byte) => byte ^ 1), challenge, key),
      provePairing(uid, { ...challenge, nonce: challenge.nonce.map((byte) => byte ^ 1) }, key),
      provePairing(uid, challenge, { ...(await importLongTermKey(unlockTestPairingKey.map((byte) => byte ^ 1))), id: key.id }),
    ]);
    others.forEach((other) => expect(other).not.toEqual(proof));
    expect(await provePairing(uid, challenge, key)).toEqual(proof);
    const trust = await proveTrust(uid, challenge, key);
    expect(trust.keepLock).toBe(true);
    expect(trust.proof).not.toEqual(proof.proof);
    await expect(provePairing(uid, { ...challenge, nonce: new Uint8Array(4) }, key)).rejects.toThrow(UnlockError);
  });

  it("take the recovery code as people write it", async () => {
    const proof = await proveRecovery(uid, challenge, unlockTestCode);
    expect(await proveRecovery(uid, challenge, " 4071-9925 ")).toEqual(proof);
    expect(await proveRecovery(uid, challenge, "40719926")).not.toEqual(proof);
    for (const wrong of ["", "4071992", "407199250", "4071992a", "+4071992"]) {
      await expect(proveRecovery(uid, challenge, wrong)).rejects.toThrow(UnlockError);
    }
  });

  it("read the answer of the service, also broken into lines", async () => {
    const algorithm = { name: "ECDSA", namedCurve: "P-256", hash: "SHA-256" };
    const key = await crypto.subtle.importKey("raw", unlockTestServiceKey, algorithm, false, ["verify"]);
    const { proof } = readServiceAnswer(`${unlockTestServiceAnswer.slice(0, 40)}\n ${unlockTestServiceAnswer.slice(40)}\n`);
    if (proof?.case !== "service") {
      throw new Error("wrong proof");
    }
    const signature = new Uint8Array(proof.value as Uint8Array);
    expect(await crypto.subtle.verify(algorithm, key, signature, serviceMessage(uid, challenge.serviceNonce))).toBe(true);
    expect(() => readServiceAnswer(unlockTestServiceAnswer.slice(1))).toThrow(UnlockError);
  });

  it("show the service challenge in groups of four", () => {
    expect(serviceChallengeText(uid, challenge.serviceNonce)).toBe("MOONBASE SERVICE\nSN E661-38A4-07C2-91B3\nKOD 7Q2P-S7JD");
  });
});
