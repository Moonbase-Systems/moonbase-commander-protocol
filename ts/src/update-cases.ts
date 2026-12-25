import { ModuleType } from "./gen/protocol_pb.js";
import { updateHeader, type UpdateImage } from "./update.js";

// Two small images, signed once with a key that was thrown away. An ECDSA signature is random, so it can't be made again here.

const bytes = (hex: string) => Uint8Array.from(hex.match(/../g) ?? [], (byte) => Number.parseInt(byte, 16));
const pattern = (length: number, seed: number) => Uint8Array.from({ length }, (_, index) => index * 7 + seed);

export const updateTestKey = bytes(
  "04afe359600c7d4ab4396410337958afc7a464e76d1600b9d1ea0d6a46d81d891d7dce51c2572b691e1b0646638283a0507b6658c6a50fdcdb861a3203900519d9",
);

export const updateTestImages: UpdateImage[] = [
  {
    moduleType: ModuleType.STRIP_MASTER,
    fwVersion: 0x000300,
    signature: bytes(
      "7b583535c3f6933dac33375de46470689dea94fd97ebfb6296fc524d5c42a03dc9f3520e45b9598f1f4968e44829bd0400d50405c01aa1318af60257c6736a0e",
    ),
    content: pattern(300, 3),
  },
  {
    moduleType: ModuleType.CORE,
    fwVersion: 0x010200,
    signature: bytes(
      "2b771e0ffc44271a5e1196bf84e22a461017b36bd02fc2c44ec2d57abdc410a7d3ff15ea8710d11a367d3ee3766c77b4a3bfcbc52d86015089d5105cb9cb6043",
    ),
    content: pattern(1000, 1),
  },
];

/** Every file of vectors/update/, without the extension */
export function updateVectorFiles(): Record<string, Uint8Array> {
  const parts = updateTestImages.flatMap((image) => [updateHeader(image), image.signature, image.content]);
  return { set: new Uint8Array(parts.flatMap((part) => [...part])), public_key: updateTestKey };
}
