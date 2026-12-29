import 'dart:convert';
import 'dart:typed_data';

import 'package:webcrypto/webcrypto.dart';

import 'gen/protocol.pb.dart';
import 'secure.dart';

const int recoveryCodeDigits = 8;
const int serviceAnswerSize = 64;
const int _uidSize = 8;
const int _nonceSize = 16;
const int _serviceNonceSize = 5;
const int _recoveryKind = 1;
const String _alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';

enum UnlockError implements Exception { challenge, code }

Uint8List _message(String text, List<int> uid, List<int> nonce, int nonceSize) {
  if (uid.length != _uidSize || nonce.length != nonceSize) {
    throw UnlockError.challenge;
  }
  return Uint8List.fromList([...ascii.encode(text), ...uid, ...nonce]);
}

Future<Uint8List> _prove(List<int> secret, List<int> uid, List<int> nonce, [String text = 'MBS1 UNLOCK']) async {
  final message = _message(text, uid, nonce, _nonceSize);
  final key = await HmacSecretKey.importRawKey(secret, Hash.sha256);
  return key.signBytes(message);
}

/// The proof of an app that is paired with the device: docs/unlock.md. [uid] is the one of `Hello`.
Future<Unlock> provePairing(List<int> uid, UnlockChallenge challenge, LongTermKey pairing) async => Unlock(
  pairing: PairingProof(pairingId: pairing.id, mac: await _prove(pairing.bytes, uid, challenge.nonce)),
);

/// The same proof to work with a locked device: its lock stays.
Future<Unlock> proveTrust(List<int> uid, UnlockChallenge challenge, LongTermKey pairing) async => Unlock(
  pairing: PairingProof(
    pairingId: pairing.id,
    mac: await _prove(pairing.bytes, uid, challenge.nonce, 'MBS1 TRUST'),
  ),
  keepLock: true,
);

/// The proof of the recovery code: eight digits, with any spaces and dashes. The code itself is not in it.
Future<Unlock> proveRecovery(List<int> uid, UnlockChallenge challenge, String code) async {
  final digits = code.replaceAll(RegExp(r'[\s-]'), '');
  if (!RegExp(r'^[0-9]{8}$').hasMatch(digits)) {
    throw UnlockError.code;
  }
  final number = ByteData(4)..setUint32(0, int.parse(digits), Endian.little);
  final hash = await Hash.sha256.digestBytes([...challenge.salt, _recoveryKind, ...number.buffer.asUint8List()]);
  return Unlock(recovery: await _prove(hash, uid, challenge.nonce));
}

/// The answer of Moonbase to the service challenge, as it was pasted.
Unlock readServiceAnswer(String text) {
  final compact = text.replaceAll(RegExp(r'\s'), '');
  if (!RegExp(r'^[A-Za-z0-9_-]{86}$').hasMatch(compact)) {
    throw UnlockError.code;
  }
  try {
    return Unlock(service: base64Url.decode('$compact=='));
  } on FormatException {
    throw UnlockError.code;
  }
}

/// What Moonbase signs.
Uint8List serviceMessage(List<int> uid, List<int> serviceNonce) =>
    _message('MBS1 SERVICE', uid, serviceNonce, _serviceNonceSize);

String _inFours(String text) => text.replaceAllMapped(RegExp('.{4}(?=.)'), (four) => '${four[0]}-');

/// The challenge as the device shows it.
String serviceChallengeText(List<int> uid, List<int> serviceNonce) {
  serviceMessage(uid, serviceNonce); // the lengths
  final serial = uid.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join().toUpperCase();
  final bits = serviceNonce.map((byte) => byte.toRadixString(2).padLeft(8, '0')).join();
  final code = bits.replaceAllMapped(RegExp('.{5}'), (five) => _alphabet[int.parse(five[0]!, radix: 2)]);
  return 'MOONBASE SERVICE\nSN ${_inFours(serial)}\nKOD ${_inFours(code)}';
}
