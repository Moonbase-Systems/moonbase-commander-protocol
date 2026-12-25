const TABLE = Uint32Array.from({ length: 256 }, (_, index) => {
  let value = index;
  for (let bit = 0; bit < 8; bit++) {
    value = (value & 1) !== 0 ? (value >>> 1) ^ 0xedb88320 : value >>> 1;
  }
  return value >>> 0;
});

/** CRC-32/ISO-HDLC, the one of zlib and PNG. Start with 0 and feed the parts in order. */
export function crc32(data: Uint8Array, start = 0): number {
  let crc = ~start >>> 0;
  for (const byte of data) {
    crc = ((TABLE[(crc ^ byte) & 0xff] ?? 0) ^ (crc >>> 8)) >>> 0;
  }
  return ~crc >>> 0;
}

export type TransferPart = "accepted" | "duplicate" | "gap" | "unknown" | "too_long";
export type TransferResult = { ok: true; content: Uint8Array } | { ok: false; error: "truncated" | "bad_crc" };

/** Receiver of one transfer: TransferBegin, RAW frames, TransferEnd. */
export class TransferReceiver {
  received = 0;
  private open = true;
  private readonly content: Uint8Array;

  constructor(
    readonly id: number,
    readonly total: number,
    private readonly expectedCrc: number,
  ) {
    this.content = new Uint8Array(total);
  }

  part(id: number, offset: number, data: Uint8Array): TransferPart {
    if (!this.open || id !== this.id) {
      return "unknown";
    }
    if (offset + data.length > this.total) {
      this.open = false;
      return "too_long";
    }
    if (offset < this.received) {
      return "duplicate";
    }
    if (offset > this.received) {
      return "gap";
    }
    this.content.set(data, offset);
    this.received += data.length;
    return "accepted";
  }

  finish(): TransferResult {
    const complete = this.open && this.received === this.total;
    this.open = false;
    if (!complete) {
      return { ok: false, error: "truncated" };
    }
    return crc32(this.content) === this.expectedCrc
      ? { ok: true, content: this.content }
      : { ok: false, error: "bad_crc" };
  }
}
