import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:moonbase_commander_protocol/moonbase_commander_protocol.dart';
import 'package:test/test.dart';

Uint8List load(String name) => File('../vectors/$name.bin').readAsBytesSync();

CommanderMessage open(String name) => CommanderMessage.fromBuffer(Envelope.decode(load(name)).body);

Matcher throwsEnvelope(EnvelopeError error) =>
    throwsA(isA<EnvelopeException>().having((exception) => exception.error, 'error', error));

void main() {
  final names = File('../vectors/messages.txt').readAsLinesSync();

  test('check values of both CRCs', () {
    final text = ascii.encode('123456789');
    expect(crc16Ccitt(text), 0x29b1);
    expect(crc32(text), 0xcbf43926);
    expect(crc32(text.sublist(4), crc32(text.sublist(0, 4))), 0xcbf43926);
  });

  test('every message decodes and encodes to the same frame', () {
    expect(names.length, greaterThan(40));
    for (final name in names) {
      final frame = load(name);
      final envelope = Envelope.decode(frame);
      final message = CommanderMessage.fromBuffer(envelope.body);
      expect(message.whichBody(), isNot(CommanderMessage_Body.notSet), reason: name);
      final again = Envelope(flags: envelope.flags, seq: envelope.seq, body: message.writeToBuffer()).encode();
      expect(again, frame, reason: name);
    }
  });

  test('fields by name', () {
    expect(open('encoder_turn').encoderEvent.delta, -3);
    expect(open('settings').settings.hasSounds(), isTrue);
    expect(open('settings').settings.sounds, isFalse);
    expect(open('settings').settings.hasDeckFullCharge(), isFalse);
    expect(open('hello_unknown_field').hello.name, 'Commander');
    expect(open('unknown_oneof').whichBody(), CommanderMessage_Body.notSet);
  });

  test('raw body', () {
    final raw = RawBody.decode(Envelope.decode(load('raw_chunk')).body);
    expect([raw.transferId, raw.offset, ...raw.data], [5, 0x100, 0xaa, 0xbb]);
    expect(Envelope(flags: flagRaw, seq: 100, body: raw.encode()).encode(), load('raw_chunk'));
    expect(() => RawBody.decode(Uint8List(7)), throwsEnvelope(EnvelopeError.badLength));
  });

  test('damaged frames are refused', () {
    expect(() => Envelope.decode(load('bad_crc')), throwsEnvelope(EnvelopeError.badCrc));
    expect(() => Envelope.decode(load('truncated')), throwsEnvelope(EnvelopeError.truncated));
  });

  test('stream finds the good frames whatever the size of the chunks', () {
    final bytes = load('stream');
    for (final size in [1, 2, 7, 64, bytes.length]) {
      final stream = FrameStream();
      final seqs = <int>[];
      for (var at = 0; at < bytes.length; at += size) {
        final end = at + size < bytes.length ? at + size : bytes.length;
        seqs.addAll(stream.push(bytes.sublist(at, end)).map((frame) => frame.seq));
      }
      seqs.addAll(stream.idle().map((frame) => frame.seq));
      expect(seqs, [4, 6], reason: 'chunks of $size');
      expect(stream.badCrc, greaterThan(0));
    }
  });

  test('a profile goes through a transfer', () {
    final content = load('profile_content');
    final begin = open('transfer_profile').transferBegin;
    final receiver = TransferReceiver(id: begin.transferId, total: begin.totalLength, expectedCrc: begin.crc32);
    expect(receiver.part(5, 0, content), TransferPart.unknown);
    expect(receiver.part(6, 0, content.sublist(0, 100)), TransferPart.accepted);
    expect(receiver.part(6, 0, content.sublist(0, 100)), TransferPart.duplicate);
    expect(receiver.part(6, 150, content.sublist(150)), TransferPart.gap);
    expect(receiver.part(6, 100, content.sublist(100)), TransferPart.accepted);
    final profile = Profile.fromBuffer(receiver.finish()!);
    expect(profile.mappings, hasLength(4));
    expect(profile.mappings[2].range.min, -600);

    final damaged = TransferReceiver(id: 1, total: 4, expectedCrc: 0)..part(1, 0, Uint8List.fromList([1, 2, 3, 4]));
    expect(damaged.finish(), isNull);
    expect(TransferReceiver(id: 1, total: 4, expectedCrc: 0).part(1, 0, Uint8List(5)), TransferPart.tooLong);
  });
}
