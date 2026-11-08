import { readFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { fromBinary, toBinary } from "@bufbuild/protobuf";
import { describe, expect, it } from "vitest";
import {
  badCrcFrame,
  encodeCase,
  protoCases,
  rawChunkFrame,
  truncatedFrame,
  unknownFieldFrame,
  unknownOneofFrame,
} from "./cases.js";
import { crc16Ccitt, decodeEnvelope, decodeRawBody, FLAG_RAW } from "./envelope.js";
import { CommanderMessageSchema, Role } from "./gen/protocol_pb.js";
import { mapEncoder, mapFader, mapKey, projectsToMidi } from "./midi.js";

const vectors = resolve(dirname(fileURLToPath(import.meta.url)), "../../vectors");

function load(name: string): Uint8Array {
  return new Uint8Array(readFileSync(resolve(vectors, name)));
}

describe("envelope", () => {
  it("matches the CRC-16/CCITT-FALSE check value", () => {
    expect(crc16Ccitt(new TextEncoder().encode("123456789"))).toBe(0x29b1);
  });

  it("rejects a short buffer and a reserved flag", () => {
    expect(decodeEnvelope(new Uint8Array([1, 0, 0])).ok).toBe(false);
    const frame = encodeCase(protoCases[0]);
    const reserved = new Uint8Array(frame);
    reserved[1] = 0x02;
    const decoded = decodeEnvelope(reserved);
    expect(decoded.ok).toBe(false);
    if (!decoded.ok) {
      expect(decoded.error).toBe("bad_version");
    }
  });
});

describe("concordance vectors", () => {
  it("encodes each protobuf case to the committed frame", () => {
    for (const entry of protoCases) {
      expect(Array.from(encodeCase(entry))).toEqual(Array.from(load(`${entry.name}.bin`)));
      const decoded = decodeEnvelope(load(`${entry.name}.bin`));
      expect(decoded.ok).toBe(true);
      if (!decoded.ok) {
        continue;
      }
      const message = fromBinary(CommanderMessageSchema, decoded.envelope.body);
      expect(toBinary(CommanderMessageSchema, message)).toEqual(decoded.envelope.body);
    }
  });

  it("round-trips the raw chunk", () => {
    const frame = rawChunkFrame();
    expect(Array.from(frame)).toEqual(Array.from(load("raw_chunk.bin")));
    const decoded = decodeEnvelope(frame);
    expect(decoded.ok).toBe(true);
    if (!decoded.ok) {
      return;
    }
    expect(decoded.envelope.flags).toBe(FLAG_RAW);
    const raw = decodeRawBody(decoded.envelope.body);
    expect(raw).toEqual({ offset: 0x100, data: new Uint8Array([0xaa, 0xbb]) });
  });

  it("keeps known fields when an unknown field is appended", () => {
    const frame = unknownFieldFrame();
    expect(Array.from(frame)).toEqual(Array.from(load("hello_unknown_field.bin")));
    const decoded = decodeEnvelope(frame);
    expect(decoded.ok).toBe(true);
    if (!decoded.ok) {
      return;
    }
    const message = fromBinary(CommanderMessageSchema, decoded.envelope.body);
    expect(message.body.case).toBe("hello");
    if (message.body.case === "hello") {
      expect(message.body.value.role).toBe(Role.CORE);
      expect(message.body.value.keyCount).toBe(3);
    }
  });

  it("accepts an unknown oneof arm without throwing", () => {
    const frame = unknownOneofFrame();
    expect(Array.from(frame)).toEqual(Array.from(load("unknown_oneof.bin")));
    const decoded = decodeEnvelope(frame);
    expect(decoded.ok).toBe(true);
    if (!decoded.ok) {
      return;
    }
    const message = fromBinary(CommanderMessageSchema, decoded.envelope.body);
    expect(message.body.case).toBeUndefined();
  });

  it("rejects a bad crc and a truncated frame", () => {
    expect(Array.from(badCrcFrame())).toEqual(Array.from(load("bad_crc.bin")));
    expect(Array.from(truncatedFrame())).toEqual(Array.from(load("truncated.bin")));
    const bad = decodeEnvelope(badCrcFrame());
    const short = decodeEnvelope(truncatedFrame());
    expect(bad.ok).toBe(false);
    expect(short.ok).toBe(false);
    if (!bad.ok) {
      expect(bad.error).toBe("bad_crc");
    }
    if (!short.ok) {
      expect(short.error).toBe("truncated");
    }
  });
});

describe("midi projection", () => {
  it("maps every key, encoder and fader, and nothing else", () => {
    for (let index = 0; index <= 8; index++) {
      expect(mapKey(index, true)).toEqual({ kind: "note_on", channel: 0, number: 36 + index, value: 127 });
      expect(mapKey(index, false)?.kind).toBe("note_off");
    }
    expect(mapKey(9, true)).toBeNull();
    for (let index = 0; index <= 15; index++) {
      expect(mapEncoder(index, 10)?.number).toBe(16 + index);
    }
    expect(mapEncoder(16, 1)).toBeNull();
    expect(mapEncoder(0, 128)).toBeNull();
    for (let index = 0; index <= 7; index++) {
      expect(mapFader(index, 16383)).toEqual({ kind: "cc", channel: 0, number: 32 + index, value: 127 });
    }
    expect(mapFader(0, 127)?.value).toBe(0);
    expect(mapFader(8, 0)).toBeNull();
    expect(projectsToMidi("keyEvent")).toBe(true);
    expect(projectsToMidi("encoderEvent")).toBe(true);
    expect(projectsToMidi("faderEvent")).toBe(true);
    for (const kind of ["keyFace", "screenWidgets", "profileStore", "powerVerdict", "hello", "assetBegin"]) {
      expect(projectsToMidi(kind)).toBe(false);
    }
  });
});
