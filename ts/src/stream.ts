import { decodeEnvelope, ENVELOPE_VERSION, FLAG_RAW, HEADER_SIZE, MAX_BODY, readU16, type Envelope } from "./envelope.js";

/** Silence after which the receiver calls idle(). */
export const STREAM_IDLE_MS = 200;

/**
 * Cuts a byte stream (Web Serial) into envelopes. After a damaged header or a bad
 * CRC it drops one byte and looks for the next frame.
 */
export class FrameStream {
  badCrc = 0;
  skipped = 0;
  private pending: Uint8Array = new Uint8Array(0);

  push(chunk: Uint8Array): Envelope[] {
    const data = new Uint8Array(this.pending.length + chunk.length);
    data.set(this.pending);
    data.set(chunk, this.pending.length);
    return this.drain(data, false);
  }

  /**
   * Call when no byte came for STREAM_IDLE_MS. Noise can look like the header of a
   * long frame and hide the good frames behind it; this finds them.
   */
  idle(): Envelope[] {
    return this.drain(this.pending, true);
  }

  private drain(data: Uint8Array, idle: boolean): Envelope[] {
    const frames: Envelope[] = [];
    let at = 0;
    while (data.length - at >= HEADER_SIZE) {
      const length = readU16(data, at + 4);
      const [version = 0, flags = 0] = data.subarray(at, at + 2);
      if (version !== ENVELOPE_VERSION || (flags & ~FLAG_RAW) !== 0 || length > MAX_BODY) {
        at++;
        this.skipped++;
        continue;
      }
      const end = at + HEADER_SIZE + length;
      if (data.length < end) {
        if (!idle) {
          break;
        }
        at++;
        this.skipped++;
        continue;
      }
      const decoded = decodeEnvelope(data.subarray(at, end));
      if (!decoded.ok) {
        this.badCrc++;
        this.skipped++;
        at++;
        continue;
      }
      frames.push(decoded.envelope);
      at = end;
    }
    if (idle) {
      this.skipped += data.length - at;
      at = data.length;
    }
    this.pending = data.slice(at);
    return frames;
  }
}
