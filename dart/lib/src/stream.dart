import 'dart:typed_data';

import 'envelope.dart';

/// Silence after which the receiver calls [FrameStream.idle].
const Duration streamIdle = Duration(milliseconds: 200);

/// Cuts a byte stream into envelopes. After a damaged header or a bad CRC it
/// drops one byte and looks for the next frame.
final class FrameStream {
  int badCrc = 0;
  int skipped = 0;
  Uint8List _pending = Uint8List(0);

  List<Envelope> push(Uint8List chunk) {
    final data = Uint8List(_pending.length + chunk.length)
      ..setAll(0, _pending)
      ..setAll(_pending.length, chunk);
    return _drain(data, idle: false);
  }

  /// Call when no byte came for [streamIdle]. Noise can look like the header of
  /// a long frame and hide the good frames behind it; this finds them.
  List<Envelope> idle() => _drain(_pending, idle: true);

  List<Envelope> _drain(Uint8List data, {required bool idle}) {
    final frames = <Envelope>[];
    var at = 0;
    while (data.length - at >= headerSize) {
      final length = data[at + 4] | (data[at + 5] << 8);
      final headerOk = data[at] == envelopeVersion && (data[at + 1] & ~flagRaw) == 0 && length <= maxBody;
      final end = at + headerSize + length;
      if (headerOk && data.length < end && !idle) {
        break;
      }
      if (headerOk && data.length >= end) {
        try {
          frames.add(Envelope.decode(Uint8List.sublistView(data, at, end)));
          at = end;
          continue;
        } on EnvelopeException {
          badCrc++;
        }
      }
      at++;
      skipped++;
    }
    if (idle) {
      skipped += data.length - at;
      at = data.length;
    }
    _pending = Uint8List.fromList(Uint8List.sublistView(data, at));
    return frames;
  }
}
