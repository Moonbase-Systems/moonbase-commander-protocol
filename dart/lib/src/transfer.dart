import 'dart:typed_data';

final Uint32List _table = Uint32List.fromList([
  for (var index = 0; index < 256; index++)
    Iterable<int>.generate(8).fold(index, (value, _) => (value & 1) != 0 ? (value >>> 1) ^ 0xedb88320 : value >>> 1),
]);

/// CRC-32/ISO-HDLC, the one of zlib and PNG. Start with 0 and feed the parts in order.
int crc32(Uint8List data, [int start = 0]) {
  var crc = start ^ 0xffffffff;
  for (final byte in data) {
    crc = _table[(crc ^ byte) & 0xff] ^ (crc >>> 8);
  }
  return crc ^ 0xffffffff;
}

enum TransferPart { accepted, duplicate, gap, unknown, tooLong }

/// Receiver of one transfer: TransferBegin, RAW frames, TransferEnd.
final class TransferReceiver {
  TransferReceiver({required this.id, required this.total, required this.expectedCrc}) : _content = Uint8List(total);

  final int id;
  final int total;
  final int expectedCrc;
  final Uint8List _content;
  int _received = 0;
  bool _open = true;

  int get received => _received;

  TransferPart part(int transferId, int offset, Uint8List data) {
    if (!_open || transferId != id) {
      return TransferPart.unknown;
    }
    if (offset + data.length > total) {
      _open = false;
      return TransferPart.tooLong;
    }
    if (offset != _received) {
      return offset < _received ? TransferPart.duplicate : TransferPart.gap;
    }
    _content.setAll(offset, data);
    _received += data.length;
    return TransferPart.accepted;
  }

  /// The content, or null when bytes are missing or the CRC-32 does not agree.
  Uint8List? finish() {
    final complete = _open && _received == total;
    _open = false;
    return complete && crc32(_content) == expectedCrc ? _content : null;
  }
}
