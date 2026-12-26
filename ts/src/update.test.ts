import { readFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { describe, expect, it } from "vitest";
import { ModuleType } from "./gen/protocol_pb.js";
import { updateTestImages, updateTestKey, updateTestNotes, updateVectorFiles } from "./update-cases.js";
import { readReleaseNotes, readUpdateFile, UpdateFileError, updateTransfer, verifyUpdate } from "./update.js";

const vectors = resolve(dirname(fileURLToPath(import.meta.url)), "../../vectors/update");
const set = () => new Uint8Array(readFileSync(resolve(vectors, "set.bin")));

const reason = (file: Uint8Array) => {
  try {
    readUpdateFile(file);
  } catch (error) {
    return error instanceof UpdateFileError ? error.reason : error;
  }
  return "read";
};
const changed = (at: number, value: number) => {
  const file = set();
  file[at] = value;
  return file;
};

describe("a file with firmware", () => {
  it("is the same as the committed vector", () => {
    for (const [name, content] of Object.entries(updateVectorFiles())) {
      expect(new Uint8Array(readFileSync(resolve(vectors, `${name}.bin`)))).toEqual(content);
    }
  });

  it("holds the images of a set, each with its signature", async () => {
    const { images, notes } = readUpdateFile(set());
    expect(images).toEqual(updateTestImages);
    expect(notes).toEqual(updateTestNotes);
    expect(readReleaseNotes(notes!).notes[0]).toMatchObject({ titlePl: "Próba", titleEn: "Trial" });
    expect(updateTransfer(notes!)).toMatchObject({ case: "notes", value: { fwVersion: 0x010200, oldestAllowed: 0x010000 } });
    for (const image of [...images, notes!]) {
      expect(await verifyUpdate(image, updateTestKey)).toBe(true);
      expect(await verifyUpdate({ ...image, fwVersion: image.fwVersion + 1 }, updateTestKey)).toBe(false);
      expect(await verifyUpdate({ ...image, oldestAllowed: 0 }, updateTestKey)).toBe(false);
      expect(await verifyUpdate({ ...image, moduleType: ModuleType.BAY }, updateTestKey)).toBe(false);
      expect(await verifyUpdate({ ...image, content: image.content.slice(1) }, updateTestKey)).toBe(false);
    }
    expect(updateTransfer(images[0]!)).toMatchObject({ case: "firmware", value: { moduleType: ModuleType.STRIP_MASTER } });
  });

  it("is refused when it is damaged", () => {
    const file = set();
    expect(reason(new Uint8Array())).toBe("format");
    expect(reason(changed(0, 0))).toBe("format");
    expect(reason(changed(4, 1))).toBe("format");
    expect(reason(changed(6, 1))).toBe("format");
    expect(reason(changed(5, 0))).toBe("twice"); // now it says that it is the list of changes, too
    expect(reason(changed(5, 77))).toBe("module");
    expect(reason(file.slice(0, 40))).toBe("truncated");
    expect(reason(file.slice(0, -1))).toBe("truncated");
    expect(reason(changed(12, 0x2b))).toBe("format"); // one byte less: the next image starts in the wrong place
    const first = file.slice(0, 384);
    expect(reason(new Uint8Array([...first, ...first]))).toBe("twice");
    expect(reason(changed(384 + 1084 + 8, 1))).toBe("notes"); // a list for another version than its header says
  });
});
