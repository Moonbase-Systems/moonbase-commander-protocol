export const ENVELOPE_VERSION = 1;
export const FLAG_RAW = 0x01;
export const HEADER_SIZE = 8;
export const MAX_BODY = 4096;
export const RAW_HEADER_SIZE = 8;

export type EnvelopeError = "truncated" | "bad_version" | "bad_crc" | "bad_length" | "no_space";

export type Envelope = {
  version: number;
  flags: number;
  seq: number;
  body: Uint8Array;
};

function crcUpdate(crc: number, data: Uint8Array): number {
  let value = crc & 0xffff;
  for (const byte of data) {
    value ^= byte << 8;
    for (let bit = 0; bit < 8; bit++) {
      value = (value & 0x8000) !== 0 ? ((value << 1) ^ 0x1021) & 0xffff : (value << 1) & 0xffff;
    }
  }
  return value;
}

export function crc16Ccitt(data: Uint8Array): number {
  return crcUpdate(0xffff, data);
}

function writeU16(out: Uint8Array, offset: number, value: number): void {
  out[offset] = value & 0xff;
  out[offset + 1] = (value >> 8) & 0xff;
}

export function readU16(data: Uint8Array, offset: number): number {
  return new DataView(data.buffer, data.byteOffset, data.byteLength).getUint16(offset, true);
}

export function encodeEnvelope(flags: number, seq: number, body: Uint8Array): Uint8Array {
  if ((flags & ~FLAG_RAW) !== 0 || body.length > MAX_BODY) {
    throw new Error("bad_length");
  }
  const out = new Uint8Array(HEADER_SIZE + body.length);
  out[0] = ENVELOPE_VERSION;
  out[1] = flags;
  writeU16(out, 2, seq);
  writeU16(out, 4, body.length);
  out.set(body, HEADER_SIZE);
  let crc = crcUpdate(0xffff, out.subarray(0, 6));
  crc = crcUpdate(crc, out.subarray(HEADER_SIZE));
  writeU16(out, 6, crc);
  return out;
}

export function decodeEnvelope(input: Uint8Array): { ok: true; envelope: Envelope } | { ok: false; error: EnvelopeError } {
  if (input.length < HEADER_SIZE) {
    return { ok: false, error: "truncated" };
  }
  const [version = 0, flags = 0] = input;
  const length = readU16(input, 4);
  if (version !== ENVELOPE_VERSION || (flags & ~FLAG_RAW) !== 0) {
    return { ok: false, error: "bad_version" };
  }
  if (length > MAX_BODY) {
    return { ok: false, error: "bad_length" };
  }
  const total = HEADER_SIZE + length;
  if (input.length < total) {
    return { ok: false, error: "truncated" };
  }
  if (input.length !== total) {
    return { ok: false, error: "bad_length" };
  }
  let crc = crcUpdate(0xffff, input.subarray(0, 6));
  crc = crcUpdate(crc, input.subarray(HEADER_SIZE));
  if (crc !== readU16(input, 6)) {
    return { ok: false, error: "bad_crc" };
  }
  return {
    ok: true,
    envelope: {
      version,
      flags,
      seq: readU16(input, 2),
      body: input.slice(HEADER_SIZE),
    },
  };
}

export function encodeRawBody(transferId: number, offset: number, data: Uint8Array): Uint8Array {
  if (RAW_HEADER_SIZE + data.length > MAX_BODY) {
    throw new Error("bad_length");
  }
  const out = new Uint8Array(RAW_HEADER_SIZE + data.length);
  const view = new DataView(out.buffer);
  view.setUint16(0, transferId, true);
  view.setUint32(4, offset, true);
  out.set(data, RAW_HEADER_SIZE);
  return out;
}

export type RawBody = { transferId: number; offset: number; data: Uint8Array };

export function decodeRawBody(body: Uint8Array): RawBody | { error: "bad_length" } {
  if (body.length < RAW_HEADER_SIZE) {
    return { error: "bad_length" };
  }
  const view = new DataView(body.buffer, body.byteOffset, body.byteLength);
  if (view.getUint16(2, true) !== 0) {
    return { error: "bad_length" };
  }
  return {
    transferId: view.getUint16(0, true),
    offset: view.getUint32(4, true),
    data: body.slice(RAW_HEADER_SIZE),
  };
}
