import { create, toBinary } from "@bufbuild/protobuf";
import { ModuleType, ReleaseNotesSchema } from "./gen/protocol_pb.js";
import { updateHeader, type UpdateImage } from "./update.js";

// Two small images and a list of changes, signed once with a key that was thrown away. An ECDSA signature is random, so it can't be made again here.

const bytes = (hex: string) => Uint8Array.from(hex.match(/../g) ?? [], (byte) => Number.parseInt(byte, 16));
const pattern = (length: number, seed: number) => Uint8Array.from({ length }, (_, index) => index * 7 + seed);

export const updateTestKey = bytes(
  "04838ea38221d1c1c38c2905fd75b6ec3ec43aafa67eeacb7b1eb0842a11c89177a75d9e7b9f1aed62cd85e0e2634063ee92bd3a9fbd68a6bfdbd161cf3a4a9125",
);

export const updateTestImages: UpdateImage[] = [
  {
    moduleType: ModuleType.STRIP_MASTER,
    fwVersion: 0x000300,
    oldestAllowed: 0x000200,
    signature: bytes(
      "a398e400b90eb358f8fa1b7700030547e7c1f92d75b15a15506949b09101ce7a75d2855c802e9ad0008a0f75d4d36c5f589cdc1c2f1fd690d3683aa99d471e4f",
    ),
    content: pattern(300, 3),
  },
  {
    moduleType: ModuleType.CORE,
    fwVersion: 0x010200,
    oldestAllowed: 0x010000,
    signature: bytes(
      "37ed3459e611b508a5d92091c5d7e602073270fd8b500e62ad24e6bd0777f2c84add7f4980a8cf0f18be837d9ebd6a2d9f8e14c1465f524ae306f1228cae2331",
    ),
    content: pattern(1000, 1),
  },
];

export const updateTestNotes: UpdateImage = {
  moduleType: ModuleType.UNSPECIFIED,
  fwVersion: 0x010200,
  oldestAllowed: 0x010000,
  signature: bytes(
    "e96ddd8ce437ccca5ca091fcea249672bf7caef042bf84679b9c582c6f514008a3f17c5df88ccbd18f554f02797ff55e0807e50e02e75329fc8e4b0d7cb34b54",
  ),
  content: new Uint8Array(
    toBinary(
      ReleaseNotesSchema,
      create(ReleaseNotesSchema, {
        fwVersion: 0x010200,
        released: 1798070400,
        oldestAllowed: 0x010000,
        notes: [{ titlePl: "Próba", titleEn: "Trial", textPl: "Zdanie.", textEn: "A sentence." }],
      }),
    ),
  ),
};

/** Every file of vectors/update/, without the extension */
export function updateVectorFiles(): Record<string, Uint8Array> {
  const parts = [...updateTestImages, updateTestNotes].flatMap((image) => [updateHeader(image), image.signature, image.content]);
  return { set: new Uint8Array(parts.flatMap((part) => [...part])), public_key: updateTestKey };
}
