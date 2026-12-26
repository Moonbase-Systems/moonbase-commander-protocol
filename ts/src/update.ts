import { fromBinary, type MessageInitShape } from "@bufbuild/protobuf";
import { ModuleType, ReleaseNotesSchema, type ReleaseNotes, type TransferBeginSchema } from "./gen/protocol_pb.js";

// Files with signed firmware: docs/update.md. One file can hold the images of a whole set.

export const UPDATE_HEADER_SIZE = 20;
export const UPDATE_SIGNATURE_SIZE = 64;
const FORMAT = 2;
const MAGIC = [0x4d, 0x42, 0x46, 0x57]; // MBFW

type Bytes = Uint8Array<ArrayBuffer>;

export type UpdateImage = {
  /** UNSPECIFIED: the content is the list of changes. */
  moduleType: ModuleType;
  /** As in Hello: (major << 16) | (minor << 8) | patch */
  fwVersion: number;
  /** From this version nobody goes back further than to that one. */
  oldestAllowed: number;
  signature: Bytes;
  content: Bytes;
};

export type UpdateFile = {
  /** In the order of the file, one for a type of module */
  images: UpdateImage[];
  /** The list of changes, signed as an image */
  notes?: UpdateImage;
};

export class UpdateFileError extends Error {
  constructor(readonly reason: "format" | "truncated" | "module" | "twice" | "notes") {
    super(reason);
    this.name = "UpdateFileError";
  }
}

/** The first bytes of an image in a file. They are signed together with the content. */
export function updateHeader(image: Omit<UpdateImage, "signature">): Bytes {
  const header = new Uint8Array(UPDATE_HEADER_SIZE);
  const view = new DataView(header.buffer);
  header.set(MAGIC);
  view.setUint8(4, FORMAT);
  view.setUint8(5, image.moduleType);
  view.setUint32(8, image.fwVersion, true);
  view.setUint32(12, image.content.length, true);
  view.setUint32(16, image.oldestAllowed, true);
  return header;
}

/** All parts of a file. Throws UpdateFileError. The signatures are not checked here. */
export function readUpdateFile(file: Uint8Array): UpdateFile {
  const parts: UpdateImage[] = [];
  const view = new DataView(file.buffer, file.byteOffset, file.byteLength);
  for (let at = 0; at < file.length || parts.length === 0; ) {
    const content = at + UPDATE_HEADER_SIZE + UPDATE_SIGNATURE_SIZE;
    if (MAGIC.some((byte, index) => file[at + index] !== byte)) {
      throw new UpdateFileError("format");
    }
    if (content > file.length) {
      throw new UpdateFileError("truncated");
    }
    if (view.getUint8(at + 4) !== FORMAT || view.getUint16(at + 6, true) !== 0) {
      throw new UpdateFileError("format");
    }
    const moduleType: ModuleType = view.getUint8(at + 5);
    if (ModuleType[moduleType] === undefined) {
      throw new UpdateFileError("module");
    }
    if (parts.some((image) => image.moduleType === moduleType)) {
      throw new UpdateFileError("twice");
    }
    const end = content + view.getUint32(at + 12, true);
    if (end === content || end > file.length) {
      throw new UpdateFileError("truncated");
    }
    parts.push({
      moduleType,
      fwVersion: view.getUint32(at + 8, true),
      oldestAllowed: view.getUint32(at + 16, true),
      signature: file.slice(content - UPDATE_SIGNATURE_SIZE, content),
      content: file.slice(content, end),
    });
    at = end;
  }
  const images = parts.filter((part) => part.moduleType !== ModuleType.UNSPECIFIED);
  const notes = parts.find((part) => part.moduleType === ModuleType.UNSPECIFIED);
  if (notes !== undefined) {
    readReleaseNotes(notes);
  }
  return { images, ...(notes && { notes }) };
}

/** The list of changes in `UpdateFile.notes`. Throws UpdateFileError. */
export function readReleaseNotes(notes: UpdateImage): ReleaseNotes {
  try {
    const list = fromBinary(ReleaseNotesSchema, notes.content);
    if (list.fwVersion === notes.fwVersion && list.oldestAllowed === notes.oldestAllowed) {
      return list;
    }
  } catch {
    // The same answer as below
  }
  throw new UpdateFileError("notes");
}

/** Is the image signed with this key (P-256, 65 bytes, uncompressed)? The device decides for itself; this tells it earlier. */
export async function verifyUpdate(image: UpdateImage, publicKey: Bytes): Promise<boolean> {
  const algorithm = { name: "ECDSA", namedCurve: "P-256", hash: "SHA-256" };
  const key = await crypto.subtle.importKey("raw", publicKey, algorithm, false, ["verify"]);
  const signed = new Uint8Array(UPDATE_HEADER_SIZE + image.content.length);
  signed.set(updateHeader(image));
  signed.set(image.content, UPDATE_HEADER_SIZE);
  return crypto.subtle.verify(algorithm, key, image.signature, signed);
}

/** What TransferBegin says about the image. The content of the transfer is `image.content`. */
export function updateTransfer(image: UpdateImage): NonNullable<MessageInitShape<typeof TransferBeginSchema>["content"]> {
  const { moduleType, fwVersion, oldestAllowed, signature } = image;
  if (moduleType === ModuleType.UNSPECIFIED) {
    return { case: "notes", value: { fwVersion, oldestAllowed, signature } };
  }
  return { case: "firmware", value: { moduleType, fwVersion, oldestAllowed, signature } };
}
