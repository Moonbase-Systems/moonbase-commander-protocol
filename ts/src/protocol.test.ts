import { readdirSync, readFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { fromBinary, toBinary } from "@bufbuild/protobuf";
import { describe, expect, it } from "vitest";
import { encodeCase, helloFrame, profileContent, protoCases, streamBytes, vectorFiles } from "./cases.js";
import { crc16Ccitt, decodeEnvelope, decodeRawBody, encodeRawBody, FLAG_RAW, type Envelope } from "./envelope.js";
import { ActionKind, ActionKindSchema, CommanderMessageSchema, FaceKind, ProfileSchema } from "./gen/protocol_pb.js";
import { isDeviceAction, mapCoreKey, mapEncoder, mapEncoderDeckKey, mapFader, mapKey, projectsToMidi } from "./midi.js";
import { FrameStream } from "./stream.js";
import { crc32, TransferReceiver } from "./transfer.js";

const vectors = resolve(dirname(fileURLToPath(import.meta.url)), "../../vectors");

function load(name: string): Uint8Array {
  return new Uint8Array(readFileSync(resolve(vectors, `${name}.bin`)));
}

function open(frame: Uint8Array): Envelope {
  const decoded = decodeEnvelope(frame);
  if (!decoded.ok) {
    throw new Error(decoded.error);
  }
  return decoded.envelope;
}

describe("envelope", () => {
  it("matches the CRC-16/CCITT-FALSE check value", () => {
    expect(crc16Ccitt(new TextEncoder().encode("123456789"))).toBe(0x29b1);
  });

  it("rejects a short buffer, a reserved flag, a bad crc and extra bytes", () => {
    const frame = helloFrame();
    const reserved = new Uint8Array(frame);
    reserved[1] = 0x02;
    const longer = new Uint8Array(frame.length + 1);
    longer.set(frame);
    expect(decodeEnvelope(load("truncated"))).toEqual({ ok: false, error: "truncated" });
    expect(decodeEnvelope(reserved)).toEqual({ ok: false, error: "bad_version" });
    expect(decodeEnvelope(load("bad_crc"))).toEqual({ ok: false, error: "bad_crc" });
    expect(decodeEnvelope(longer)).toEqual({ ok: false, error: "bad_length" });
  });
});

describe("concordance vectors", () => {
  it("are the committed files, no more and no less", () => {
    const files = vectorFiles();
    for (const [name, bytes] of Object.entries(files)) {
      expect(Buffer.from(load(name)).toString("hex"), name).toBe(Buffer.from(bytes).toString("hex"));
    }
    const committed = readdirSync(vectors).filter((file) => file.endsWith(".bin"));
    expect(committed.sort()).toEqual(Object.keys(files).map((name) => `${name}.bin`).sort());
  });

  it("cover every message of the catalogue", () => {
    const covered = new Set(protoCases.map((entry) => entry.body.case));
    for (const field of CommanderMessageSchema.fields) {
      expect(covered, field.localName).toContain(field.localName);
    }
  });

  it("decode and encode to the same bytes", () => {
    for (const entry of protoCases) {
      const body = open(load(entry.name)).body;
      const message = fromBinary(CommanderMessageSchema, body);
      expect(message.body.case).toBe(entry.body.case);
      expect(toBinary(CommanderMessageSchema, message)).toEqual(body);
    }
  });

  it("keep a present field that has the default value", () => {
    const message = fromBinary(CommanderMessageSchema, open(load("settings")).body);
    expect(message.body.case === "settings" && message.body.value.sounds).toBe(false);
    expect(message.body.case === "settings" && message.body.value.deckFullCharge).toBeUndefined();
  });

  it("carry the raw chunk", () => {
    const envelope = open(load("raw_chunk"));
    expect(envelope.flags).toBe(FLAG_RAW);
    expect(decodeRawBody(envelope.body)).toEqual({ transferId: 5, offset: 0x100, data: new Uint8Array([0xaa, 0xbb]) });
    expect(decodeRawBody(new Uint8Array(7))).toEqual({ error: "bad_length" });
    expect(decodeRawBody(new Uint8Array([5, 0, 1, 0, 0, 0, 0, 0]))).toEqual({ error: "bad_length" });
    const far = decodeRawBody(encodeRawBody(0xffff, 0xfffffff0, new Uint8Array(0)));
    expect(far).toEqual({ transferId: 0xffff, offset: 0xfffffff0, data: new Uint8Array(0) });
  });

  it("keep known fields next to an unknown one and accept an unknown message", () => {
    const hello = fromBinary(CommanderMessageSchema, open(load("hello_unknown_field")).body);
    expect(hello.body.case === "hello" && hello.body.value.name).toBe("Commander");
    expect(fromBinary(CommanderMessageSchema, open(load("unknown_oneof")).body).body.case).toBeUndefined();
  });
});

describe("stream", () => {
  it("finds the good frames whatever the size of the chunks", () => {
    const bytes = streamBytes();
    for (const size of [1, 2, 7, 64, bytes.length]) {
      const stream = new FrameStream();
      const seqs: number[] = [];
      for (let at = 0; at < bytes.length; at += size) {
        seqs.push(...stream.push(bytes.subarray(at, at + size)).map((frame) => frame.seq));
      }
      seqs.push(...stream.idle().map((frame) => frame.seq));
      expect(seqs, `chunks of ${size}`).toEqual([4, 6]);
      expect(stream.badCrc).toBeGreaterThan(0);
      expect(stream.push(helloFrame()).map((frame) => frame.seq)).toEqual([1]);
    }
  });
});

describe("stream without noise", () => {
  it("needs no pause", () => {
    const stream = new FrameStream();
    const seqs = protoCases.flatMap((entry) => stream.push(encodeCase(entry)).map((frame) => frame.seq));
    expect(seqs).toEqual(protoCases.map((entry) => entry.seq));
    expect(stream.skipped).toBe(0);
  });
});

describe("transfer", () => {
  it("matches the CRC-32 check value, also in parts", () => {
    const text = new TextEncoder().encode("123456789");
    expect(crc32(text)).toBe(0xcbf43926);
    expect(crc32(text.subarray(4), crc32(text.subarray(0, 4)))).toBe(0xcbf43926);
  });

  it("carries a profile, reports a gap and ignores a repeated part", () => {
    const content = profileContent();
    const receiver = new TransferReceiver(6, content.length, crc32(content));
    expect(receiver.part(5, 0, content.subarray(0, 10))).toBe("unknown");
    expect(receiver.part(6, 0, content.subarray(0, 100))).toBe("accepted");
    expect(receiver.part(6, 0, content.subarray(0, 100))).toBe("duplicate");
    expect(receiver.part(6, 150, content.subarray(150))).toBe("gap");
    expect(receiver.received).toBe(100);
    expect(receiver.part(6, 100, content.subarray(100))).toBe("accepted");
    const result = receiver.finish();
    expect(result.ok).toBe(true);
    if (result.ok) {
      const profile = fromBinary(ProfileSchema, result.content);
      expect(profile.mappings).toHaveLength(4);
      expect(profile.faces[0]?.kind).toBe(FaceKind.CAMERA);
    }
  });

  it("refuses a short, a damaged and a too long content", () => {
    const content = new Uint8Array([1, 2, 3, 4]);
    const short = new TransferReceiver(1, 4, crc32(content));
    short.part(1, 0, content.subarray(0, 3));
    expect(short.finish()).toEqual({ ok: false, error: "truncated" });
    const damaged = new TransferReceiver(1, 4, crc32(content));
    damaged.part(1, 0, new Uint8Array([1, 2, 3, 5]));
    expect(damaged.finish()).toEqual({ ok: false, error: "bad_crc" });
    const long = new TransferReceiver(1, 4, crc32(content));
    expect(long.part(1, 0, new Uint8Array(5))).toBe("too_long");
    expect(long.part(1, 0, content)).toBe("unknown");
  });
});

describe("midi projection", () => {
  it("maps every key, encoder and fader, and nothing else", () => {
    for (let index = 0; index <= 8; index++) {
      expect(mapKey(index, true)).toEqual({ kind: "note_on", channel: 0, number: 36 + index, value: 127 });
      expect(mapKey(index, false)?.kind).toBe("note_off");
    }
    expect(mapKey(9, true)).toBeNull();
    for (let index = 0; index <= 7; index++) {
      expect(mapCoreKey(index, true)).toEqual({ kind: "note_on", channel: 0, number: 45 + index, value: 127 });
      expect(mapCoreKey(index, false)).toEqual({ kind: "note_off", channel: 0, number: 45 + index, value: 0 });
    }
    expect(mapCoreKey(8, true)).toBeNull();
    for (let index = 0; index <= 2; index++) {
      expect(mapEncoderDeckKey(index, true)).toEqual({ kind: "note_on", channel: 0, number: 53 + index, value: 127 });
      expect(mapEncoderDeckKey(index, false)).toEqual({ kind: "note_off", channel: 0, number: 53 + index, value: 0 });
    }
    expect(mapEncoderDeckKey(3, true)).toBeNull();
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
    const projected = CommanderMessageSchema.fields.map((field) => field.localName).filter(projectsToMidi);
    expect(projected).toEqual(["keyEvent", "encoderEvent", "faderEvent"]);
  });

  it("knows every action that the device does itself", () => {
    for (const { number } of ActionKindSchema.values) {
      expect(isDeviceAction(number)).toBe(number >= ActionKind.PROFILE);
    }
  });
});
