import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:moonbase_commander_protocol/moonbase_commander_protocol.dart';
import 'package:moonbase_commander_protocol/src/secure.dart' show EphemeralKey;
import 'package:test/test.dart';
import 'package:webcrypto/webcrypto.dart' show EcdhPrivateKey, EllipticCurve;

Uint8List read(String name) => File('../vectors/$name.bin').readAsBytesSync();

Uint8List load(String name) => read('session/$name');

Matcher refuses(SecureErrorReason reason) =>
    throwsA(isA<SecureException>().having((exception) => exception.reason, 'reason', reason));

final Matcher refusesAnyhow = throwsA(isA<SecureException>());

final SecureCredential token = SecureCredential.token(load('token_secret'));
final Uint8List ping = read('ping');

Uint8List flipped(Uint8List bytes, int at, [int bit = 1]) => Uint8List.fromList(bytes)..[at] ^= bit;

/// The fixed key pair of a vector. The public half comes from its hello.
Future<EphemeralKey> fixedKey(String handshake, String side) async {
  final hello = load('${handshake}_${side}_${handshake == 'cable' ? 'public' : 'hello'}');
  final publicKey = hello.sublist(hello.length - 65);
  String url(List<int> bytes) => base64Url.encode(bytes).replaceAll('=', '');
  final privateKey = await EcdhPrivateKey.importJsonWebKey({
    'kty': 'EC',
    'crv': 'P-256',
    'd': url(load('${handshake}_${side}_private')),
    'x': url(publicKey.sublist(1, 33)),
    'y': url(publicKey.sublist(33)),
  }, EllipticCurve.p256);
  return (privateKey: privateKey, publicKey: publicKey);
}

typedef Pair = ({SecureSession app, SecureSession device});

/// The handshake of the vectors: every message has the same bytes as in TypeScript.
Future<Pair> openVector(String name, SecureCredential credential) async {
  final app = await AppHandshake.start(credential, ephemeral: await fixedKey(name, 'app'));
  expect(app.hello, load('${name}_app_hello'));
  final device = DeviceHandshake.receive(app.hello, ephemeral: await fixedKey(name, 'device'));
  expect(device.request.auth, credential.auth);
  final deviceHello = await device.answer(credential);
  expect(deviceHello, load('${name}_device_hello'));
  final appConfirm = await app.answer(deviceHello);
  expect(appConfirm, load('${name}_app_confirm'));
  final opened = await device.confirm(appConfirm, stillValid: true);
  expect(opened.confirmation, load('${name}_device_confirm'));
  return (app: await app.finish(opened.confirmation), device: opened.session);
}

/// Fresh keys, up to the confirmation of the app.
Future<({AppHandshake app, DeviceHandshake device, Uint8List confirmation})> meet(
  SecureCredential appCredential,
  SecureCredential? deviceCredential,
) async {
  final app = await AppHandshake.start(appCredential);
  final device = DeviceHandshake.receive(app.hello);
  return (app: app, device: device, confirmation: await app.answer(await device.answer(deviceCredential)));
}

Future<({SecureChannel app, SecureChannel device})> connect() async {
  final met = await meet(token, token);
  final opened = await met.device.confirm(met.confirmation, stillValid: true);
  return (app: (await met.app.finish(opened.confirmation)).channel, device: opened.session.channel);
}

void main() {
  test('the pairing on the cable gives both sides the key of the vectors', () async {
    final app = await CablePairing.start(isDevice: false, ephemeral: await fixedKey('cable', 'app'));
    final device = await CablePairing.start(isDevice: true, ephemeral: await fixedKey('cable', 'device'));
    final keys = [await app.finish(device.publicKey), await device.finish(app.publicKey)];
    for (final key in keys) {
      expect(key.bytes, load('cable_long_term_key'));
      expect(key.id, load('cable_long_term_id'));
    }
    await expectLater(app.finish(device.publicKey), refuses(SecureErrorReason.state));
    final good = device.publicKey;
    for (final bad in [good.sublist(0, 64), flipped(good, 0, 6), flipped(good, 40)]) {
      final side = await CablePairing.start(isDevice: false);
      await expectLater(side.finish(bad), refuses(SecureErrorReason.format));
    }
  });

  test('handshakes give the bytes of the vectors', () async {
    final first = await openVector('token', token);
    for (final key in [first.app.longTerm!, first.device.longTerm!]) {
      expect(key.bytes, load('token_long_term_key'));
      expect(key.id, load('token_long_term_id'));
      expect('$key', isNot(contains('${key.bytes.first}')));
    }
    final again = await openVector('long_term', SecureCredential.longTerm(first.app.longTerm!));
    expect(again.app.longTerm, isNull);
    await openVector('qr', SecureCredential.qr(load('qr_secret')));
  });

  test('frames are received as frames.txt says, and made again', () async {
    final pair = await openVector('token', token);
    final lines = File('../vectors/session/frames.txt').readAsLinesSync();
    expect(lines.length, greaterThanOrEqualTo(20));
    for (final line in lines) {
      final [to, name, result, envelopeName] = line.split(' ');
      final frame = load(name);
      final (receiver, sender) = to == 'device'
          ? (pair.device.channel, pair.app.channel)
          : (pair.app.channel, pair.device.channel);
      if (result != 'ok') {
        await expectLater(receiver.open(frame), refuses(SecureErrorReason.values.byName(result)), reason: line);
        continue;
      }
      final envelope = read(envelopeName);
      expect(await receiver.open(frame), envelope, reason: line);
      sender.next = [
        for (var i = 8; i >= 1; i--) frame[i],
      ].fold(BigInt.zero, (value, byte) => (value << 8) | BigInt.from(byte));
      expect(await sender.seal(envelope), frame, reason: line);
    }
  });

  test('a wrong, missing or expired token is refused', () async {
    final wrong = SecureCredential.token(flipped(load('token_secret'), 15));
    final first = await meet(wrong, token);
    await expectLater(first.device.confirm(first.confirmation, stillValid: true), refuses(SecureErrorReason.confirm));
    await expectLater(first.device.confirm(first.confirmation, stillValid: true), refuses(SecureErrorReason.state));
    final unknown = await meet(token, null);
    await expectLater(
      unknown.device.confirm(unknown.confirmation, stillValid: true),
      refuses(SecureErrorReason.confirm),
    );
    final late = await meet(token, token);
    await expectLater(late.device.confirm(late.confirmation, stillValid: false), refuses(SecureErrorReason.confirm));

    final fixed = DeviceHandshake.receive(
      load('token_app_hello'),
      ephemeral: await fixedKey('token', 'device'),
    );
    await fixed.answer(token);
    await expectLater(
      fixed.confirm(load('token_app_confirm_wrong_token'), stillValid: true),
      refuses(SecureErrorReason.confirm),
    );
  });

  test('changed, cut and reflected handshake messages are refused', () async {
    final hello = load('token_app_hello');
    for (final bad in [Uint8List(0), hello.sublist(0, 75), Uint8List.fromList([...hello, 0]), ping]) {
      expect(() => DeviceHandshake.receive(bad), refuses(SecureErrorReason.format));
    }
    expect(() => DeviceHandshake.receive(Uint8List.fromList(hello)..[1] = 2), refuses(SecureErrorReason.version));
    await expectLater(
      DeviceHandshake.receive(flipped(hello, 75)).answer(token),
      refuses(SecureErrorReason.format),
      reason: 'point off the curve',
    );
    for (final at in [0, 1, 2, 3, 66]) {
      final app = await AppHandshake.start(token);
      final device = DeviceHandshake.receive(app.hello);
      final changed = flipped(await device.answer(token), at);
      await expectLater(
        app.answer(changed).then((confirmation) => device.confirm(confirmation, stillValid: true)),
        refusesAnyhow,
        reason: 'device hello $at',
      );
    }
    final met = await meet(token, token);
    await expectLater(
      met.app.finish(Uint8List.fromList(met.confirmation)..[0] = 0x23),
      refuses(SecureErrorReason.confirm),
      reason: 'reflected',
    );
    await expectLater(
      met.device.confirm(met.confirmation.sublist(0, 32), stillValid: true),
      refuses(SecureErrorReason.format),
    );
  });

  test('the handshake goes only forward', () async {
    final app = await AppHandshake.start(token);
    await expectLater(app.finish(load('token_device_confirm')), refuses(SecureErrorReason.state));
    final device = DeviceHandshake.receive(app.hello);
    await expectLater(
      device.confirm(load('token_app_confirm'), stillValid: true),
      refuses(SecureErrorReason.state),
    );
    final met = await meet(token, token);
    await expectLater(met.app.answer(load('token_device_hello')), refuses(SecureErrorReason.state));
    final closed = await AppHandshake.start(token)
      ..close();
    await expectLater(closed.answer(load('token_device_hello')), refuses(SecureErrorReason.state));
    expect(() => SecureCredential.token(Uint8List(15)), refuses(SecureErrorReason.format));
  });

  test('every flipped bit and every cut is refused, and the session goes on', () async {
    final pair = await connect();
    final other = await connect();
    final frame = await pair.app.seal(ping);
    for (var bit = 0; bit < 8 * frame.length; bit++) {
      await expectLater(pair.device.open(flipped(frame, bit ~/ 8, 1 << (bit % 8))), refusesAnyhow, reason: 'bit $bit');
    }
    for (var length = 0; length < frame.length; length++) {
      await expectLater(pair.device.open(frame.sublist(0, length)), refusesAnyhow, reason: 'cut to $length');
    }
    await expectLater(other.device.open(frame), refuses(SecureErrorReason.tag), reason: 'another session');
    // Both copies at the same time: one passes.
    final results = await Future.wait([
      for (var i = 0; i < 2; i++) pair.device.open(frame).then((_) => true, onError: (_) => false),
    ]);
    expect(results, [true, false]);
  });

  test('frames keep the order of the calls', () async {
    final pair = await connect();
    final frames = await Future.wait([
      for (final name in ['session/max_envelope', 'ping', 'key_down']) pair.device.seal(read(name)),
    ]);
    expect(frames.map((frame) => frame[1]), [0, 1, 2]);
    expect(await Future.wait(frames.map(pair.app.open)), [
      load('max_envelope'),
      ping,
      read('key_down'),
    ]);
  });

  test('the session ends with the counter, and carries only an envelope', () async {
    final pair = await connect();
    await expectLater(pair.app.seal(Uint8List(7)), refuses(SecureErrorReason.format));
    await expectLater(pair.app.seal(Uint8List(4105)), refuses(SecureErrorReason.format));
    expect(pair.app.next, BigInt.zero);
    pair.app.next = (BigInt.one << 64) - BigInt.two;
    expect(await pair.device.open(await pair.app.seal(ping)), ping);
    await expectLater(pair.app.seal(ping), refuses(SecureErrorReason.counter));
    expect(pair.app.isOpen, isFalse);
    await expectLater(pair.app.seal(ping), refuses(SecureErrorReason.state));
  });
}
