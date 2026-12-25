import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:meta/meta.dart';
import 'package:webcrypto/webcrypto.dart';

import 'envelope.dart';

// The encrypted session around the envelopes: docs/session.md has every byte.
// Every primitive comes from package:webcrypto (BoringSSL, or WebCrypto in a browser).

const int secureVersion = 1;
const int secureTokenSize = 16;
const int secureLongTermSize = 32;
const int secureKeyIdSize = 8;
const int _publicKeySize = 65;
const int _macSize = 32;
const int _tagSize = 16;
const int _frameHeaderSize = 9;
const int secureAppHelloSize = 3 + secureKeyIdSize + _publicKeySize;
const int secureDeviceHelloSize = 2 + _publicKeySize;
const int secureConfirmSize = 1 + _macSize;

/// Bytes that a frame adds to its envelope.
const int secureOverhead = _frameHeaderSize + _tagSize;
const int _envelopeMax = headerSize + maxBody;
const int secureFrameMax = secureOverhead + _envelopeMax;

// First byte of a message. None of them is 1, the first byte of an envelope in plaintext.
const int _typeAppHello = 0x20;
const int _typeDeviceHello = 0x21;
const int _typeAppConfirm = 0x22;
const int _typeDeviceConfirm = 0x23;
const int _typeFrame = 0x40;

const int _toDevice = 1;
const int _toApp = 2;
final BigInt _counterEnd = (BigInt.one << 64) - BigInt.one;

enum SecureErrorReason {
  /// The call does not belong to this moment, or the session is closed.
  state,

  /// Type, length, a reserved field or a public key off the curve.
  format,
  version,

  /// The other side does not know the secret.
  confirm,

  /// Counter not greater than the last accepted one.
  replay,

  /// Frame changed, or not from this session and direction.
  tag,

  /// Counters used up, the session is closed.
  counter,
}

final class SecureException implements Exception {
  const SecureException(this.reason);

  final SecureErrorReason reason;

  @override
  String toString() => 'SecureException(${reason.name})';
}

/// What a session is authenticated with. The value is the code on the wire.
enum SecureAuth {
  /// Token of the NFC tag, 16 bytes, used once.
  token(1),

  /// Key of an earlier pairing.
  longTerm(2),

  /// Secret of the QR code, 16 bytes, used once.
  qr(3);

  const SecureAuth(this.code);

  final int code;
}

/// The key of a pairing. Keep [bytes] in the key store of the phone.
final class LongTermKey {
  LongTermKey._(this.id, this.bytes);

  final Uint8List id;
  final Uint8List bytes;

  static Future<LongTermKey> fromBytes(List<int> bytes) async {
    if (bytes.length != secureLongTermSize) {
      throw const SecureException(SecureErrorReason.format);
    }
    final own = Uint8List.fromList(bytes);
    final digest = await Hash.sha256.digestBytes(own);
    return LongTermKey._(Uint8List.fromList(digest.sublist(0, secureKeyIdSize)), own);
  }

  // Never the key itself: this text can end up in a log.
  @override
  String toString() => 'LongTermKey';
}

final class SecureCredential {
  SecureCredential._(this.auth, this._keyId, List<int> secret) : _secret = Uint8List.fromList(secret);

  factory SecureCredential.token(List<int> token) => SecureCredential._short(SecureAuth.token, token);

  factory SecureCredential.qr(List<int> secret) => SecureCredential._short(SecureAuth.qr, secret);

  factory SecureCredential.longTerm(LongTermKey key) => SecureCredential._(SecureAuth.longTerm, key.id, key.bytes);

  factory SecureCredential._short(SecureAuth auth, List<int> secret) {
    if (secret.length != secureTokenSize) {
      throw const SecureException(SecureErrorReason.format);
    }
    return SecureCredential._(auth, Uint8List(secureKeyIdSize), secret);
  }

  final SecureAuth auth;
  final Uint8List _keyId;
  final Uint8List _secret;
}

/// What the app asks the device for. [keyId] is there only for a long-term key.
final class SecureRequest {
  const SecureRequest._(this.auth, this.keyId);

  final SecureAuth auth;
  final Uint8List? keyId;
}

/// An open session. [longTerm] is there after a session that began with a token or a QR secret.
final class SecureSession {
  const SecureSession._(this.channel, this.longTerm);

  final SecureChannel channel;
  final LongTermKey? longTerm;
}

final class _Keys {
  const _Keys(this.tx, this.rx, this.confirm, this.longTerm);

  final AesGcmSecretKey tx;
  final AesGcmSecretKey rx;
  final HmacSecretKey confirm;
  final LongTermKey? longTerm;
}

typedef EphemeralKey = ({EcdhPrivateKey privateKey, Uint8List publicKey});

Future<EphemeralKey> _makeEphemeral() async {
  final pair = await EcdhPrivateKey.generateKey(EllipticCurve.p256);
  return (privateKey: pair.privateKey, publicKey: await pair.publicKey.exportRawKey());
}

Uint8List _join(List<List<int>> parts) {
  final out = BytesBuilder();
  parts.forEach(out.add);
  return out.takeBytes();
}

void _wipe(Uint8List bytes) => bytes.fillRange(0, bytes.length, 0);

/// ECDH. The import refuses a point that is not on the curve. The caller wipes the result.
Future<Uint8List> _agree(EcdhPrivateKey privateKey, Uint8List peerPublicKey) async {
  try {
    return await privateKey.deriveBits(256, await EcdhPublicKey.importRawKey(peerPublicKey, EllipticCurve.p256));
  } catch (_) {
    throw const SecureException(SecureErrorReason.format);
  }
}

/// The pairing on the cable, on either side: [publicKey] goes to the other one in `PairingOffer`, and [finish] with the
/// key of the other side gives both the same long-term key. The cable is the proof, so there is no secret.
final class CablePairing {
  CablePairing._(this._isDevice, this.publicKey, this._privateKey);

  /// [ephemeral] is only for the tests of this package.
  static Future<CablePairing> start({required bool isDevice, @visibleForTesting EphemeralKey? ephemeral}) async {
    final own = ephemeral ?? await _makeEphemeral();
    return CablePairing._(isDevice, own.publicKey, own.privateKey);
  }

  final bool _isDevice;
  final Uint8List publicKey;
  EcdhPrivateKey? _privateKey;

  /// Once: the private key is gone afterwards.
  Future<LongTermKey> finish(Uint8List peerPublicKey) async {
    final privateKey = _privateKey;
    _privateKey = null;
    if (privateKey == null) {
      throw const SecureException(SecureErrorReason.state);
    }
    final peer = Uint8List.fromList(peerPublicKey);
    if (peer.length != _publicKeySize || peer[0] != 0x04) {
      throw const SecureException(SecureErrorReason.format);
    }
    final shared = await _agree(privateKey, peer);
    final hkdf = await HkdfSecretKey.importRawKey(shared);
    _wipe(shared);
    final info = _join([ascii.encode('MBS1 CABLE'), if (_isDevice) peer, publicKey, if (!_isDevice) peer]);
    final bytes = await hkdf.deriveBits(8 * secureLongTermSize, Hash.sha256, Uint8List(0), info);
    final key = await LongTermKey.fromBytes(bytes);
    _wipe(bytes);
    return key;
  }
}

/// ECDH, then HKDF-SHA-256 with the secret as salt.
Future<_Keys> _deriveKeys({
  required bool isDevice,
  required EcdhPrivateKey privateKey,
  required Uint8List peerPublicKey,
  required Uint8List secret,
  required Uint8List transcript,
  required bool pairing,
}) async {
  final shared = await _agree(privateKey, peerPublicKey);
  final hkdf = await HkdfSecretKey.importRawKey(shared);
  _wipe(shared);
  final keys = await hkdf.deriveBits(512, Hash.sha256, secret, _join([ascii.encode('MBS1 KEYS'), transcript]));
  final toApp = await AesGcmSecretKey.importRawKey(Uint8List.sublistView(keys, 0, 16));
  final toDevice = await AesGcmSecretKey.importRawKey(Uint8List.sublistView(keys, 16, 32));
  final confirm = await HmacSecretKey.importRawKey(Uint8List.sublistView(keys, 32), Hash.sha256);
  _wipe(keys);
  LongTermKey? longTerm;
  if (pairing) {
    final info = _join([ascii.encode('MBS1 LT'), transcript]);
    final bytes = await hkdf.deriveBits(8 * secureLongTermSize, Hash.sha256, secret, info);
    longTerm = await LongTermKey.fromBytes(bytes);
    _wipe(bytes);
  }
  return isDevice ? _Keys(toApp, toDevice, confirm, longTerm) : _Keys(toDevice, toApp, confirm, longTerm);
}

/// HMAC input: role, then both hellos. The role keeps one confirmation from serving as the other.
Uint8List _confirmInput({required bool fromApp, required Uint8List transcript}) =>
    _join([ascii.encode(fromApp ? 'A' : 'U'), transcript]);

Future<Uint8List> _writeConfirm(HmacSecretKey key, {required bool fromApp, required Uint8List transcript}) async =>
    _join([
      [fromApp ? _typeAppConfirm : _typeDeviceConfirm],
      await key.signBytes(_confirmInput(fromApp: fromApp, transcript: transcript)),
    ]);

/// The library compares in constant time.
Future<void> _checkConfirm(
  HmacSecretKey key,
  Uint8List message, {
  required bool fromApp,
  required Uint8List transcript,
}) async {
  if (message.length != secureConfirmSize || message[0] != (fromApp ? _typeAppConfirm : _typeDeviceConfirm)) {
    throw const SecureException(SecureErrorReason.format);
  }
  final input = _confirmInput(fromApp: fromApp, transcript: transcript);
  if (!await key.verifyBytes(Uint8List.sublistView(message, 1), input)) {
    throw const SecureException(SecureErrorReason.confirm);
  }
}

/// One step at a time and in order. Any error ends the handshake and drops its keys.
final class _Steps {
  _Steps(this._drop);

  final void Function() _drop;
  int _step = 0;
  bool _busy = false;

  Future<T> run<T>(int step, Future<T> Function() work) async {
    if (_busy || _step != step) {
      throw const SecureException(SecureErrorReason.state);
    }
    _busy = true;
    try {
      final result = await work();
      if (_step != step) {
        throw const SecureException(SecureErrorReason.state); // closed in the meantime
      }
      _step++;
      return result;
    } catch (_) {
      close();
      rethrow;
    } finally {
      _busy = false;
    }
  }

  void close() {
    _step = -1;
    _drop();
  }
}

/// The app side: send [hello], then [answer] the hello of the device, then [finish] with its confirmation.
final class AppHandshake {
  AppHandshake._(this.hello, this._ephemeral, this._secret, this._pairing);

  /// [ephemeral] is only for the tests of this package.
  static Future<AppHandshake> start(
    SecureCredential credential, {
    @visibleForTesting EphemeralKey? ephemeral,
  }) async {
    final own = ephemeral ?? await _makeEphemeral();
    final hello = _join([
      [_typeAppHello, secureVersion, credential.auth.code],
      credential._keyId,
      own.publicKey,
    ]);
    final secret = Uint8List.fromList(credential._secret);
    return AppHandshake._(hello, own.privateKey, secret, credential.auth != SecureAuth.longTerm);
  }

  /// The first message.
  final Uint8List hello;
  final bool _pairing;
  EcdhPrivateKey? _ephemeral;
  final Uint8List _secret;
  Uint8List _transcript = Uint8List(0);
  _Keys? _keys;
  late final _Steps _steps = _Steps(() {
    _ephemeral = null;
    _wipe(_secret);
    _keys = null;
  });

  /// Reads the hello of the device and gives the confirmation of the app.
  Future<Uint8List> answer(Uint8List message) => _steps.run(0, () async {
    final input = Uint8List.fromList(message);
    if (input.length != secureDeviceHelloSize || input[0] != _typeDeviceHello) {
      throw const SecureException(SecureErrorReason.format);
    }
    if (input[1] != secureVersion) {
      throw const SecureException(SecureErrorReason.version);
    }
    if (input[2] != 0x04) {
      throw const SecureException(SecureErrorReason.format);
    }
    final privateKey = _ephemeral!;
    _ephemeral = null;
    _transcript = _join([hello, input]);
    final keys = await _deriveKeys(
      isDevice: false,
      privateKey: privateKey,
      peerPublicKey: Uint8List.sublistView(input, 2),
      secret: _secret,
      transcript: _transcript,
      pairing: _pairing,
    );
    _wipe(_secret);
    _keys = keys;
    return _writeConfirm(keys.confirm, fromApp: true, transcript: _transcript);
  });

  /// Reads the confirmation of the device and gives the open session.
  Future<SecureSession> finish(Uint8List message) => _steps.run(1, () async {
    final keys = _keys!;
    _keys = null;
    await _checkConfirm(keys.confirm, Uint8List.fromList(message), fromApp: false, transcript: _transcript);
    return SecureSession._(SecureChannel._(false, keys.tx, keys.rx), keys.longTerm);
  });

  void close() => _steps.close();
}

/// The device side: find the credential for [request], [answer] with it, then [confirm].
final class DeviceHandshake {
  DeviceHandshake._(this._appHello, this.request, this._ephemeral);

  /// Reads the first message of the app. [ephemeral] is only for the tests of this package.
  factory DeviceHandshake.receive(Uint8List message, {@visibleForTesting EphemeralKey? ephemeral}) {
    final hello = Uint8List.fromList(message);
    if (hello.length != secureAppHelloSize || hello[0] != _typeAppHello) {
      throw const SecureException(SecureErrorReason.format);
    }
    if (hello[1] != secureVersion) {
      throw const SecureException(SecureErrorReason.version);
    }
    final auth = SecureAuth.values.where((value) => value.code == hello[2]).firstOrNull;
    final keyId = hello.sublist(3, 3 + secureKeyIdSize);
    final isLongTerm = auth == SecureAuth.longTerm;
    if (auth == null || hello[3 + secureKeyIdSize] != 0x04 || (!isLongTerm && keyId.any((byte) => byte != 0))) {
      throw const SecureException(SecureErrorReason.format);
    }
    return DeviceHandshake._(hello, SecureRequest._(auth, isLongTerm ? keyId : null), ephemeral);
  }

  final Uint8List _appHello;
  final SecureRequest request;
  EphemeralKey? _ephemeral;
  bool _refused = false;
  Uint8List _transcript = Uint8List(0);
  _Keys? _keys;
  late final _Steps _steps = _Steps(() {
    _ephemeral = null;
    _keys = null;
  });

  /// Gives the hello of the device. Without a valid credential pass null: the answer looks the same and the
  /// confirmation then fails, so the app does not learn which pairings exist.
  Future<Uint8List> answer(SecureCredential? credential) => _steps.run(0, () async {
    if (credential != null && credential.auth != request.auth) {
      throw const SecureException(SecureErrorReason.format);
    }
    final own = _ephemeral ?? await _makeEphemeral();
    _ephemeral = null;
    _refused = credential == null;
    final secret = Uint8List.fromList(credential?._secret ?? Uint8List(secureLongTermSize));
    if (credential == null) {
      fillRandomBytes(secret);
    }
    final hello = _join([
      [_typeDeviceHello, secureVersion],
      own.publicKey,
    ]);
    _transcript = _join([_appHello, hello]);
    _keys = await _deriveKeys(
      isDevice: true,
      privateKey: own.privateKey,
      peerPublicKey: Uint8List.sublistView(_appHello, 3 + secureKeyIdSize),
      secret: secret,
      transcript: _transcript,
      pairing: request.auth != SecureAuth.longTerm,
    );
    _wipe(secret);
    return hello;
  });

  /// Checks the confirmation of the app. Send the `confirmation`, then the session is open. [stillValid] tells whether
  /// the credential is valid now. The caller invalidates a token or a QR secret after this call, whatever the result.
  Future<({Uint8List confirmation, SecureSession session})> confirm(Uint8List message, {required bool stillValid}) =>
      _steps.run(1, () async {
        final keys = _keys!;
        _keys = null;
        await _checkConfirm(keys.confirm, Uint8List.fromList(message), fromApp: true, transcript: _transcript);
        if (_refused || !stillValid) {
          throw const SecureException(SecureErrorReason.confirm);
        }
        return (
          confirmation: await _writeConfirm(keys.confirm, fromApp: false, transcript: _transcript),
          session: SecureSession._(SecureChannel._(true, keys.tx, keys.rx), keys.longTerm),
        );
      });

  void close() => _steps.close();
}

void _putCounter(Uint8List out, int at, BigInt counter) {
  final low = (counter & BigInt.from(0xffffffff)).toInt();
  ByteData.sublistView(out)
    ..setUint32(at, low, Endian.little)
    ..setUint32(at + 4, (counter >> 32).toInt(), Endian.little);
}

BigInt _getCounter(Uint8List bytes, int at) {
  final view = ByteData.sublistView(bytes);
  return (BigInt.from(view.getUint32(at + 4, Endian.little)) << 32) | BigInt.from(view.getUint32(at, Endian.little));
}

Uint8List _nonce(int direction, BigInt counter) {
  final out = Uint8List(12);
  ByteData.sublistView(out).setUint32(0, direction, Endian.little);
  _putCounter(out, 4, counter);
  return out;
}

/// An open session. Each frame carries one whole envelope. Close it with the transport: a new connection needs a new
/// handshake.
final class SecureChannel {
  SecureChannel._(this._isDevice, AesGcmSecretKey this._tx, AesGcmSecretKey this._rx);

  final bool _isDevice;
  AesGcmSecretKey? _tx;
  AesGcmSecretKey? _rx;
  BigInt _received = BigInt.zero;
  // The library is asynchronous. One frame at a time in each direction keeps the frames in the order of the calls,
  // and keeps two copies of one frame from both passing the counter.
  Future<void> _sealing = Future.value();
  Future<void> _opening = Future.value();

  /// The counter of the next frame. Only for the tests of this package.
  @visibleForTesting
  BigInt next = BigInt.zero;

  bool get isOpen => _tx != null;

  /// Encrypts one envelope. Send the frames in the order of the calls.
  Future<Uint8List> seal(Uint8List envelope) {
    final content = Uint8List.fromList(envelope);
    final work = _sealing.then((_) => _sealNow(content));
    _sealing = work.then((_) {}, onError: (_) {});
    return work;
  }

  /// Checks and decrypts one frame, or throws [SecureException]. Drop a refused frame without an answer, the session
  /// goes on.
  Future<Uint8List> open(Uint8List frame) {
    final input = Uint8List.fromList(frame);
    final work = _opening.then((_) => _openNow(input));
    _opening = work.then((_) {}, onError: (_) {});
    return work;
  }

  void close() {
    _tx = null;
    _rx = null;
  }

  Future<Uint8List> _sealNow(Uint8List content) async {
    final key = _tx;
    if (key == null) {
      throw const SecureException(SecureErrorReason.state);
    }
    if (content.length < headerSize || content.length > _envelopeMax) {
      throw const SecureException(SecureErrorReason.format);
    }
    if (next == _counterEnd) {
      close();
      throw const SecureException(SecureErrorReason.counter);
    }
    // Taken before the encryption: after an error the counter is skipped, never used again.
    final counter = next;
    next += BigInt.one;
    final header = Uint8List(_frameHeaderSize)..[0] = _typeFrame;
    _putCounter(header, 1, counter);
    final nonce = _nonce(_isDevice ? _toApp : _toDevice, counter);
    final sealed = await key.encryptBytes(content, nonce, additionalData: header, tagLength: 8 * _tagSize);
    _wipe(content);
    return _join([header, sealed]);
  }

  Future<Uint8List> _openNow(Uint8List frame) async {
    final key = _rx;
    if (key == null) {
      throw const SecureException(SecureErrorReason.state);
    }
    if (frame.length < secureOverhead + headerSize || frame.length > secureFrameMax || frame[0] != _typeFrame) {
      throw const SecureException(SecureErrorReason.format);
    }
    final counter = _getCounter(frame, 1);
    if (counter < _received || counter == _counterEnd) {
      throw const SecureException(SecureErrorReason.replay);
    }
    final Uint8List envelope;
    try {
      envelope = await key.decryptBytes(
        Uint8List.sublistView(frame, _frameHeaderSize),
        _nonce(_isDevice ? _toDevice : _toApp, counter),
        additionalData: Uint8List.sublistView(frame, 0, _frameHeaderSize),
        tagLength: 8 * _tagSize,
      );
    } catch (_) {
      throw const SecureException(SecureErrorReason.tag);
    }
    if (!isOpen) {
      throw const SecureException(SecureErrorReason.state);
    }
    // Only a good tag moves the counter, or one forged frame would block all the later ones.
    _received = counter + BigInt.one;
    return envelope;
  }
}
