import 'dart:typed_data';

import 'package:webcrypto/webcrypto.dart';

import 'gen/protocol.pb.dart';

const int updateHeaderSize = 16;
const int updateSignatureSize = 64;
const int _format = 1;
const List<int> _magic = [0x4d, 0x42, 0x46, 0x57]; // MBFW

enum UpdateFileError implements Exception { format, truncated, module, twice }

/// Signed firmware for one type of module: docs/update.md.
final class UpdateImage {
  const UpdateImage({required this.moduleType, required this.fwVersion, required this.signature, required this.content});

  final ModuleType moduleType;

  /// As in `Hello`: (major << 16) | (minor << 8) | patch
  final int fwVersion;
  final Uint8List signature;
  final Uint8List content;

  /// The first 16 bytes of an image in a file. They are signed together with the content.
  Uint8List get header {
    final header = Uint8List(updateHeaderSize)..setAll(0, _magic);
    ByteData.sublistView(header)
      ..setUint8(4, _format)
      ..setUint8(5, moduleType.value)
      ..setUint32(8, fwVersion, Endian.little)
      ..setUint32(12, content.length, Endian.little);
    return header;
  }

  /// Is it signed with this key (P-256, 65 bytes, uncompressed)? The device decides for itself; this tells it earlier.
  Future<bool> isSignedBy(Uint8List publicKey) async {
    final key = await EcdsaPublicKey.importRawKey(publicKey, EllipticCurve.p256);
    return key.verifyStream(signature, Stream.fromIterable([header, content]), Hash.sha256);
  }

  /// What `TransferBegin` says about the image. The content of the transfer is [content].
  FirmwareImage get transfer => FirmwareImage(moduleType: moduleType, fwVersion: fwVersion, signature: signature);
}

/// All images of a file, in its order. Throws [UpdateFileError]. The signatures are not checked here.
List<UpdateImage> readUpdateFile(Uint8List file) {
  final images = <UpdateImage>[];
  final view = ByteData.sublistView(file);
  var at = 0;
  do {
    for (var index = 0; index < _magic.length; index++) {
      if (at + index >= file.length || file[at + index] != _magic[index]) {
        throw UpdateFileError.format;
      }
    }
    final content = at + updateHeaderSize + updateSignatureSize;
    if (content > file.length) {
      throw UpdateFileError.truncated;
    }
    if (view.getUint8(at + 4) != _format || view.getUint16(at + 6, Endian.little) != 0) {
      throw UpdateFileError.format;
    }
    final type = ModuleType.valueOf(view.getUint8(at + 5));
    if (type == null || type == ModuleType.MODULE_TYPE_UNSPECIFIED) {
      throw UpdateFileError.module;
    }
    if (images.any((image) => image.moduleType == type)) {
      throw UpdateFileError.twice;
    }
    final end = content + view.getUint32(at + 12, Endian.little);
    if (end == content || end > file.length) {
      throw UpdateFileError.truncated;
    }
    images.add(
      UpdateImage(
        moduleType: type,
        fwVersion: view.getUint32(at + 8, Endian.little),
        signature: file.sublist(content - updateSignatureSize, content),
        content: file.sublist(content, end),
      ),
    );
    at = end;
  } while (at < file.length);
  return images;
}
