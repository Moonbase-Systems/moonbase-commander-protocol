import 'dart:io';
import 'dart:typed_data';

import 'package:moonbase_commander_protocol/moonbase_commander_protocol.dart';
import 'package:test/test.dart';
import 'package:webcrypto/webcrypto.dart';

Uint8List load(String name) => File('../vectors/unlock/$name.bin').readAsBytesSync();
String text(String name) => File('../vectors/unlock/$name.txt').readAsStringSync();

void main() {
  final uid = load('uid');
  final challenge = UnlockChallenge(nonce: load('nonce'), salt: load('salt'), serviceNonce: load('service_nonce'));

  test('the proofs are the ones of the vectors', () async {
    final key = await LongTermKey.fromBytes(load('pairing_key'));
    final pairing = (await provePairing(uid, challenge, key)).pairing;
    expect(pairing.pairingId, key.id);
    expect(pairing.mac, load('pairing_mac'));
    final trust = await proveTrust(uid, challenge, key);
    expect(trust.keepLock, isTrue);
    expect(trust.pairing.mac, load('trust_mac'));
    final code = text('recovery_code');
    expect((await proveRecovery(uid, challenge, code)).recovery, load('recovery_mac'));
    final written = ' ${code.substring(0, 4)}-${code.substring(4)} ';
    expect((await proveRecovery(uid, challenge, written)).recovery, load('recovery_mac'));
    await expectLater(proveRecovery(uid, challenge, '4071992'), throwsA(UnlockError.code));
    await expectLater(provePairing(uid, UnlockChallenge(nonce: [1]), key), throwsA(UnlockError.challenge));
  });

  test('the service challenge and its answer', () async {
    expect(serviceChallengeText(uid, challenge.serviceNonce), text('service_challenge'));
    final answer = readServiceAnswer('${text('service_answer')}\n');
    final key = await EcdsaPublicKey.importRawKey(load('service_public_key'), EllipticCurve.p256);
    expect(await key.verifyBytes(answer.service, serviceMessage(uid, challenge.serviceNonce), Hash.sha256), isTrue);
    expect(() => readServiceAnswer('abc'), throwsA(UnlockError.code));
  });
}
