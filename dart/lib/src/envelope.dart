import 'dart:typed_data';

const int envelopeVersion = 1;
const int flagRaw = 0x01;
const int headerSize = 8;
const int maxBody = 4096;
const int rawHeaderSize = 8;

enum EnvelopeError { truncated, badVersion, badCrc, badLength }

final class EnvelopeException implements Exception {
  const EnvelopeException(this.error);

  final EnvelopeError error;

  @override
  String toString() => 'EnvelopeException(${error.name})';
}

int _crcUpdate(int crc, Uint8List data) {
  for (final byte in data) {
    crc ^= byte << 8;
    for (var bit = 0; bit < 8; bit++) {
      crc = (crc & 0x8000) != 0 ? ((crc << 1) ^ 0x1021) & 0xffff : (crc << 1) & 0xffff;
    }
  }
  return crc;
}

/// CRC-16/CCITT-FALSE.
int crc16Ccitt(Uint8List data) => _crcUpdate(0xffff, data);

/// One frame on the wire. The layout is in docs/envelope.md.
final class Envelope {
  const Envelope({required this.flags, required this.seq, required this.body});

  final int flags;
  final int seq;
  final Uint8List body;

  bool get isRaw => (flags & flagRaw) != 0;

  Uint8List encode() {
    if ((flags & ~flagRaw) != 0 || body.length > maxBody) {
      throw const EnvelopeException(EnvelopeError.badLength);
    }
    final out = Uint8List(headerSize + body.length);
    final view = ByteData.sublistView(out)
      ..setUint8(0, envelopeVersion)
      ..setUint8(1, flags)
      ..setUint16(2, seq & 0xffff, Endian.little)
      ..setUint16(4, body.length, Endian.little);
    out.setAll(headerSize, body);
    view.setUint16(6, _frameCrc(out), Endian.little);
    return out;
  }

  /// [frame] must be exactly one frame.
  static Envelope decode(Uint8List frame) {
    if (frame.length < headerSize) {
      throw const EnvelopeException(EnvelopeError.truncated);
    }
    final view = ByteData.sublistView(frame);
    final flags = view.getUint8(1);
    final length = view.getUint16(4, Endian.little);
    if (view.getUint8(0) != envelopeVersion || (flags & ~flagRaw) != 0) {
      throw const EnvelopeException(EnvelopeError.badVersion);
    }
    if (length > maxBody) {
      throw const EnvelopeException(EnvelopeError.badLength);
    }
    if (frame.length < headerSize + length) {
      throw const EnvelopeException(EnvelopeError.truncated);
    }
    if (frame.length != headerSize + length) {
      throw const EnvelopeException(EnvelopeError.badLength);
    }
    if (_frameCrc(frame) != view.getUint16(6, Endian.little)) {
      throw const EnvelopeException(EnvelopeError.badCrc);
    }
    return Envelope(
      flags: flags,
      seq: view.getUint16(2, Endian.little),
      body: Uint8List.fromList(Uint8List.sublistView(frame, headerSize)),
    );
  }

  static int _frameCrc(Uint8List frame) =>
      _crcUpdate(_crcUpdate(0xffff, Uint8List.sublistView(frame, 0, 6)), Uint8List.sublistView(frame, headerSize));
}

/// Body of a RAW frame: a part of the content of one transfer.
final class RawBody {
  const RawBody({required this.transferId, required this.offset, required this.data});

  final int transferId;
  final int offset;
  final Uint8List data;

  Uint8List encode() {
    if (rawHeaderSize + data.length > maxBody) {
      throw const EnvelopeException(EnvelopeError.badLength);
    }
    final out = Uint8List(rawHeaderSize + data.length);
    ByteData.sublistView(out)
      ..setUint16(0, transferId, Endian.little)
      ..setUint32(4, offset, Endian.little);
    out.setAll(rawHeaderSize, data);
    return out;
  }

  static RawBody decode(Uint8List body) {
    final view = ByteData.sublistView(body);
    if (body.length < rawHeaderSize || view.getUint16(2, Endian.little) != 0) {
      throw const EnvelopeException(EnvelopeError.badLength);
    }
    return RawBody(
      transferId: view.getUint16(0, Endian.little),
      offset: view.getUint32(4, Endian.little),
      data: Uint8List.fromList(Uint8List.sublistView(body, rawHeaderSize)),
    );
  }
}
