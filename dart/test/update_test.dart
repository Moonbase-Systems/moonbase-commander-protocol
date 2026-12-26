import 'dart:io';
import 'dart:typed_data';

import 'package:moonbase_commander_protocol/moonbase_commander_protocol.dart';
import 'package:test/test.dart';

Uint8List load(String name) =>
    File('../vectors/update/$name.bin').readAsBytesSync();

void main() {
  test('a file holds the images of a set, each with its signature', () async {
    final key = load('public_key');
    final file = readUpdateFile(load('set'));
    final images = file.images;
    expect(images.map((image) => image.moduleType), [
      ModuleType.MODULE_TYPE_STRIP_MASTER,
      ModuleType.MODULE_TYPE_CORE,
    ]);
    expect(images.map((image) => image.fwVersion), [0x000300, 0x010200]);
    expect(images.map((image) => image.oldestAllowed), [0x000200, 0x010000]);
    expect(images.map((image) => image.content.length), [300, 1000]);
    expect(file.notes!.list.notes.single.titlePl, 'Próba');
    for (final image in [...images, file.notes!.signed]) {
      expect(await image.isSignedBy(key), isTrue);
      final other = UpdateImage(
        moduleType: image.moduleType,
        fwVersion: image.fwVersion,
        oldestAllowed: image.oldestAllowed - 1,
        signature: image.signature,
        content: image.content,
      );
      expect(await other.isSignedBy(key), isFalse);
    }
    expect(images.first.transfer.signature, images.first.signature);
  });

  test('a damaged file is refused', () {
    final file = load('set');
    Uint8List changed(int at, int value) =>
        Uint8List.fromList(file)..[at] = value;
    expect(() => readUpdateFile(Uint8List(0)), throwsA(UpdateFileError.format));
    expect(
      () => readUpdateFile(changed(4, 1)),
      throwsA(UpdateFileError.format),
    );
    expect(
      () => readUpdateFile(changed(5, 77)),
      throwsA(UpdateFileError.module),
    );
    expect(
      () => readUpdateFile(file.sublist(0, file.length - 1)),
      throwsA(UpdateFileError.truncated),
    );
    final first = file.sublist(0, 384);
    expect(
      () => readUpdateFile(Uint8List.fromList([...first, ...first])),
      throwsA(UpdateFileError.twice),
    );
  });
}
