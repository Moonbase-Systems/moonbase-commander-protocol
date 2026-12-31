import { create, fromBinary, toBinary, type MessageInitShape } from "@bufbuild/protobuf";
import { decodeRawBody, encodeEnvelope, encodeRawBody, FLAG_RAW, MAX_BODY, RAW_HEADER_SIZE, type Envelope } from "./envelope.js";
import {
  CommanderMessageSchema,
  ResultCode,
  type CommanderMessage,
  type Result,
  type TransferBegin,
} from "./gen/protocol_pb.js";
import { FrameStream, STREAM_IDLE_MS } from "./stream.js";
import { crc32, TransferReceiver } from "./transfer.js";

export type MessageBody = NonNullable<MessageInitShape<typeof CommanderMessageSchema>["body"]>;
export type MessageCase = NonNullable<CommanderMessage["body"]["case"]>;
export type MessageValue<C extends MessageCase> = Extract<CommanderMessage["body"], { case: C }>["value"];
export type TransferContent = NonNullable<
  Extract<MessageBody, { case: "transferBegin" }>["value"]["content"]
>;

export type LinkOptions = {
  /** The host numbers its transfers with odd numbers, the device with even ones. */
  side: "host" | "device";
  /** Sends one whole frame. */
  write: (frame: Uint8Array) => void;
  /** Every message that the link does not handle itself. */
  onMessage?: (message: CommanderMessage, seq: number) => void;
  /** Return a code other than OK to refuse the transfer before any content comes. */
  onTransferBegin?: (begin: TransferBegin) => ResultCode;
  /** The whole content, with a good CRC-32. The code goes to the sender. */
  onTransfer?: (begin: TransferBegin, content: Uint8Array) => ResultCode | Promise<ResultCode>;
  /** Bytes that the other side may send without a confirmation. */
  window?: number;
  timeoutMs?: number;
};

export class LinkError extends Error {
  constructor(
    readonly reason: "timeout" | "closed" | "refused",
    readonly code: ResultCode = ResultCode.UNSPECIFIED,
    /** Result.detail of a refusal */
    readonly detail = 0,
  ) {
    super(reason === "refused" ? `refused: ${ResultCode[code]}` : reason);
  }
}

type Waiting = {
  seq: number;
  /** Case of the answer; undefined for a command that ends with a Result. */
  answer?: MessageCase;
  resolve: (value: unknown) => void;
  reject: (error: LinkError) => void;
  timer: ReturnType<typeof setTimeout>;
};

type Outgoing = {
  id: number;
  begin: MessageBody;
  beginSeq: number;
  data: Uint8Array;
  started: boolean;
  sent: number;
  confirmed: number;
  window: number;
  retries: number;
  timer?: ReturnType<typeof setTimeout>;
  onProgress?: (confirmed: number, total: number) => void;
  finish: (code: ResultCode | LinkError) => void;
};

type Incoming = { begin: TransferBegin; receiver: TransferReceiver; reported: number; gap: boolean };
type Finished = { id: number; length: number; crc: number; code: ResultCode };

export type Transfer = { id: number; done: Promise<ResultCode>; abort: () => void };

/** For FactoryReset with `decks`: the device waits up to 10 s for them. */
export const RESET_DECKS_TIMEOUT_MS = 12_000;

const DEFAULT_WINDOW = 32 * 1024;
const TRANSFER_RETRIES = 5;
const TRANSFERS_AT_ONCE = 4;
const FINISHED_KEPT = 16;

/**
 * One end of the link, the same for a host and for a device: envelopes, commands with a
 * Result, questions with an answer, and transfers with a window and a repeat.
 */
export class Link {
  readonly stream = new FrameStream();
  framesIn = 0;
  framesOut = 0;
  private seq = 0;
  private open = true;
  private nextTransfer: number;
  private idle?: ReturnType<typeof setTimeout>;
  private readonly waiting: Waiting[] = [];
  private readonly outgoing = new Map<number, Outgoing>();
  private readonly incoming = new Map<number, Incoming>();
  private finished: Finished[] = [];
  private readonly timeoutMs: number;
  private readonly window: number;

  constructor(private readonly options: LinkOptions) {
    this.nextTransfer = options.side === "host" ? 1 : 2;
    this.timeoutMs = options.timeoutMs ?? 1000;
    this.window = options.window ?? DEFAULT_WINDOW;
  }

  /** Bytes from the port, in any pieces. */
  receive(chunk: Uint8Array): void {
    if (!this.open) {
      return;
    }
    clearTimeout(this.idle);
    this.idle = setTimeout(() => this.stream.idle().forEach((frame) => this.accept(frame)), STREAM_IDLE_MS);
    this.stream.push(chunk).forEach((frame) => this.accept(frame));
  }

  /** Sends a message that gets no answer. Returns its seq. */
  send(body: MessageBody): number {
    return this.frame(0, toBinary(CommanderMessageSchema, create(CommanderMessageSchema, { body })));
  }

  /** Sends a command and waits for its Result. A code other than OK is a LinkError. Some need longer: RESET_DECKS_TIMEOUT_MS. */
  async command(body: MessageBody, timeoutMs = this.timeoutMs): Promise<void> {
    await this.wait(body, undefined, timeoutMs);
  }

  /** Sends a question and waits for the message that answers it. */
  ask<C extends MessageCase>(body: MessageBody, answer: C): Promise<MessageValue<C>> {
    return this.wait(body, answer) as Promise<MessageValue<C>>;
  }

  /** Sends content. `done` gives the code of the receiver, or a LinkError when the link is lost. */
  transfer(content: TransferContent, data: Uint8Array, onProgress?: (confirmed: number, total: number) => void): Transfer {
    const id = this.nextTransfer;
    this.nextTransfer = id + 2 > 0xffff ? (id % 2 === 0 ? 2 : 1) : id + 2;
    let settle: (value: ResultCode | LinkError) => void = () => {};
    const done = new Promise<ResultCode>((resolve, reject) => {
      settle = (value) => (value instanceof LinkError ? reject(value) : resolve(value));
    });
    if (!this.open) {
      settle(new LinkError("closed"));
      return { id, done, abort: () => {} };
    }
    const transfer: Outgoing = {
      id,
      begin: {
        case: "transferBegin",
        value: { transferId: id, totalLength: data.length, crc32: crc32(data), content },
      },
      beginSeq: 0,
      data,
      started: false,
      sent: 0,
      confirmed: 0,
      window: 0,
      retries: 0,
      onProgress,
      finish: (code) => {
        clearTimeout(transfer.timer);
        this.outgoing.delete(id);
        settle(code);
      },
    };
    this.outgoing.set(id, transfer);
    transfer.beginSeq = this.send(transfer.begin);
    this.watch(transfer);
    return {
      id,
      done,
      abort: () => {
        if (this.outgoing.has(id)) {
          this.send({ case: "transferEnd", value: { transferId: id, code: ResultCode.ABORTED } });
          transfer.finish(ResultCode.ABORTED);
        }
      },
    };
  }

  result(requestSeq: number, code: ResultCode, detail = 0): void {
    this.send({ case: "result", value: { requestSeq, code, detail } });
  }

  close(): void {
    if (!this.open) {
      return;
    }
    this.open = false;
    clearTimeout(this.idle);
    for (const entry of this.waiting.splice(0)) {
      clearTimeout(entry.timer);
      entry.reject(new LinkError("closed"));
    }
    for (const transfer of [...this.outgoing.values()]) {
      transfer.finish(new LinkError("closed"));
    }
    this.incoming.clear();
  }

  private frame(flags: number, body: Uint8Array): number {
    this.seq = (this.seq + 1) & 0xffff;
    if (this.open) {
      this.framesOut++;
      this.options.write(encodeEnvelope(flags, this.seq, body));
    }
    return this.seq;
  }

  private wait(body: MessageBody, answer: MessageCase | undefined, timeoutMs = this.timeoutMs): Promise<unknown> {
    if (!this.open) {
      return Promise.reject(new LinkError("closed"));
    }
    return new Promise((resolve, reject) => {
      // Known before the frame goes out: a virtual device can answer inside write().
      const entry: Waiting = { seq: (this.seq + 1) & 0xffff, answer, resolve, reject, timer: setTimeout(() => {
        this.waiting.splice(this.waiting.indexOf(entry), 1);
        reject(new LinkError("timeout"));
      }, timeoutMs) };
      this.waiting.push(entry);
      this.send(body);
    });
  }

  private settle(entry: Waiting | undefined): Waiting | undefined {
    if (entry !== undefined) {
      clearTimeout(entry.timer);
      this.waiting.splice(this.waiting.indexOf(entry), 1);
    }
    return entry;
  }

  private accept(envelope: Envelope): void {
    if (!this.open) {
      return;
    }
    this.framesIn++;
    if ((envelope.flags & FLAG_RAW) !== 0) {
      this.acceptPart(envelope.body);
      return;
    }
    let message: CommanderMessage;
    try {
      message = fromBinary(CommanderMessageSchema, envelope.body);
    } catch {
      this.result(envelope.seq, ResultCode.UNKNOWN_MESSAGE);
      return;
    }
    const { body } = message;
    switch (body.case) {
      case undefined:
        this.result(envelope.seq, ResultCode.UNKNOWN_MESSAGE);
        return;
      case "result":
        this.acceptResult(body.value);
        return;
      case "ping":
        if (!body.value.reply) {
          this.send({ case: "ping", value: { number: body.value.number, reply: true } });
          return;
        }
        break;
      case "transferBegin":
        this.acceptBegin(body.value, envelope.seq);
        return;
      case "transferProgress": {
        const transfer = this.outgoing.get(body.value.transferId);
        if (transfer !== undefined) {
          this.acceptProgress(transfer, body.value.received, body.value.window);
        }
        return;
      }
      case "transferEnd":
        this.outgoing.get(body.value.transferId)?.finish(body.value.code);
        this.incoming.delete(body.value.transferId);
        return;
    }
    this.settle(this.waiting.find((entry) => entry.answer === body.case))?.resolve(body.value);
    this.options.onMessage?.(message, envelope.seq);
  }

  private acceptResult(result: Result): void {
    const transfer = [...this.outgoing.values()].find((entry) => !entry.started && entry.beginSeq === result.requestSeq);
    if (transfer !== undefined) {
      transfer.finish(result.code);
      return;
    }
    const entry = this.waiting.find((candidate) => candidate.seq === result.requestSeq);
    if (entry === undefined || (entry.answer !== undefined && result.code === ResultCode.OK)) {
      return; // the answer itself is still to come
    }
    this.settle(entry);
    if (result.code === ResultCode.OK) {
      entry.resolve(undefined);
    } else {
      entry.reject(new LinkError("refused", result.code, result.detail));
    }
  }

  // ---- sending content ----

  private watch(transfer: Outgoing): void {
    clearTimeout(transfer.timer);
    transfer.timer = setTimeout(() => {
      if (++transfer.retries > TRANSFER_RETRIES) {
        transfer.finish(new LinkError("timeout"));
        return;
      }
      if (transfer.started) {
        // With everything confirmed only the TransferEnd is missing: the last part asks for it again.
        const last = Math.max(0, transfer.data.length - (MAX_BODY - RAW_HEADER_SIZE));
        transfer.sent = transfer.confirmed === transfer.data.length ? last : transfer.confirmed;
        this.pump(transfer);
      } else {
        transfer.beginSeq = this.send(transfer.begin);
      }
      this.watch(transfer);
    }, this.timeoutMs);
  }

  private acceptProgress(transfer: Outgoing, received: number, window: number): void {
    const forward = received > transfer.confirmed;
    transfer.window = window;
    if (forward) {
      transfer.confirmed = received;
      transfer.sent = Math.max(transfer.sent, received);
      transfer.onProgress?.(received, transfer.data.length);
    } else if (transfer.started && received === transfer.confirmed) {
      transfer.sent = received; // a gap: from here again
    }
    if (forward || !transfer.started) {
      transfer.retries = 0;
      this.watch(transfer);
    }
    transfer.started = true;
    this.pump(transfer);
  }

  private pump(transfer: Outgoing): void {
    const { data } = transfer;
    // Each write can bring an answer at once, so the state is read again in every turn.
    while (this.outgoing.has(transfer.id) && transfer.sent < data.length) {
      const room = Math.min(transfer.confirmed, transfer.sent) + transfer.window - transfer.sent;
      const length = Math.min(MAX_BODY - RAW_HEADER_SIZE, data.length - transfer.sent, room);
      if (length <= 0) {
        return;
      }
      const offset = transfer.sent;
      transfer.sent += length;
      this.frame(FLAG_RAW, encodeRawBody(transfer.id, offset, data.subarray(offset, offset + length)));
    }
  }

  // ---- receiving content ----

  private acceptBegin(begin: TransferBegin, seq: number): void {
    const id = begin.transferId;
    const running = this.incoming.get(id);
    if (running !== undefined && running.begin.crc32 === begin.crc32 && running.begin.totalLength === begin.totalLength) {
      this.progress(running);
      return;
    }
    if (this.sendFinished(id, begin)) {
      return;
    }
    if (this.incoming.size >= TRANSFERS_AT_ONCE) {
      this.result(seq, ResultCode.BUSY);
      return;
    }
    const code = this.options.onTransferBegin?.(begin) ?? (this.options.onTransfer ? ResultCode.OK : ResultCode.NOT_ALLOWED);
    if (code !== ResultCode.OK) {
      this.result(seq, code);
      return;
    }
    const entry: Incoming = {
      begin,
      receiver: new TransferReceiver(id, begin.totalLength, begin.crc32),
      reported: 0,
      gap: false,
    };
    this.incoming.set(id, entry);
    this.progress(entry);
    if (begin.totalLength === 0) {
      void this.complete(entry);
    }
  }

  private acceptPart(body: Uint8Array): void {
    const part = decodeRawBody(body);
    if ("error" in part) {
      return;
    }
    const entry = this.incoming.get(part.transferId);
    if (entry === undefined) {
      this.sendFinished(part.transferId);
      return;
    }
    switch (entry.receiver.part(part.transferId, part.offset, part.data)) {
      case "accepted":
        entry.gap = false;
        if (entry.receiver.received === entry.receiver.total) {
          void this.complete(entry);
        } else if (entry.receiver.received - entry.reported >= this.window / 2) {
          this.progress(entry);
        }
        return;
      case "duplicate":
        // The confirmation was lost and the sender starts again from the old place: tell it once per repeat.
        if (part.offset + part.data.length >= entry.receiver.received) {
          this.progress(entry);
        }
        return;
      case "gap":
        if (!entry.gap) {
          entry.gap = true; // once, or every part on the way would ask for the same repeat
          if (entry.receiver.received !== entry.reported) {
            this.progress(entry);
          }
          this.progress(entry);
        }
        return;
      case "too_long":
        this.end(entry, ResultCode.BAD_LENGTH);
        return;
    }
  }

  private progress(entry: Incoming): void {
    entry.reported = entry.receiver.received;
    this.send({
      case: "transferProgress",
      value: { transferId: entry.begin.transferId, received: entry.reported, window: this.window },
    });
  }

  private async complete(entry: Incoming): Promise<void> {
    this.progress(entry);
    const result = entry.receiver.finish();
    if (!result.ok) {
      this.end(entry, ResultCode.BAD_CRC);
      return;
    }
    let code = ResultCode.FAILED;
    try {
      code = (await this.options.onTransfer?.(entry.begin, result.content)) ?? ResultCode.NOT_ALLOWED;
    } finally {
      this.end(entry, code);
    }
  }

  private end(entry: Incoming, code: ResultCode): void {
    const { transferId, totalLength, crc32: crc } = entry.begin;
    this.incoming.delete(transferId);
    this.finished = [...this.finished, { id: transferId, length: totalLength, crc, code }].slice(-FINISHED_KEPT);
    this.send({ case: "transferEnd", value: { transferId, code } });
  }

  /** The sender did not get the TransferEnd. */
  private sendFinished(id: number, begin?: TransferBegin): boolean {
    const old = this.finished.findLast(
      (entry) => entry.id === id && (begin === undefined || (entry.crc === begin.crc32 && entry.length === begin.totalLength)),
    );
    if (old !== undefined) {
      this.send({ case: "transferEnd", value: { transferId: id, code: old.code } });
    }
    return old !== undefined;
  }
}
