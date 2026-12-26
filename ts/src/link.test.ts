import { readFileSync } from "node:fs";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { RequestKind, ResultCode, type CommanderMessage, type TransferBegin } from "./gen/protocol_pb.js";
import { fitText, LIMITS, textBytes } from "./limits.js";
import { Link, LinkError, type LinkOptions, type TransferContent } from "./link.js";
import { crc32 } from "./transfer.js";

const file = (length: number): TransferContent => ({ case: "keyFile", value: { id: new Uint8Array(8), name: "a.gif", length } });

function bytes(length: number): Uint8Array {
  return Uint8Array.from({ length }, (_, index) => (index * 31 + (index >> 8)) & 0xff);
}

/** Two links with a wire that delivers later and may damage or lose frames. */
function pair(device: Partial<LinkOptions> = {}, fault: (frame: Uint8Array, toDevice: boolean) => Uint8Array | null = (f) => f) {
  const wire = (toDevice: boolean) => (frame: Uint8Array) => {
    const sent = fault(new Uint8Array(frame), toDevice);
    if (sent !== null) {
      setTimeout(() => (toDevice ? right : left).receive(sent), 1);
    }
  };
  const seen: CommanderMessage[] = [];
  const left: Link = new Link({ side: "host", write: wire(true) });
  const right: Link = new Link({ side: "device", write: wire(false), onMessage: (message) => seen.push(message), ...device });
  return { host: left, device: right, seen };
}

beforeEach(() => void vi.useFakeTimers());
afterEach(() => void vi.useRealTimers());

async function settled<T>(promise: Promise<T>): Promise<T | LinkError> {
  const result = promise.catch((error: unknown) => error as LinkError);
  await vi.runAllTimersAsync();
  return result;
}

describe("commands", () => {
  it("wait for the Result of their own frame", async () => {
    const { host, device } = pair({
      onMessage: (message, seq) =>
        device.result(seq, message.body.case === "profileDelete" ? ResultCode.NOT_FOUND : ResultCode.OK),
    });
    const refused = settled(host.command({ case: "profileDelete", value: { id: 9 } }));
    const good = settled(host.command({ case: "profileActivate", value: { id: 1 } }));
    expect(await refused).toMatchObject({ reason: "refused", code: ResultCode.NOT_FOUND });
    expect(await good).toBeUndefined();
  });

  it("time out and end when the link closes", async () => {
    const { host } = pair();
    expect(await settled(host.command({ case: "profileDelete", value: { id: 9 } }))).toMatchObject({ reason: "timeout" });
    const open = host.command({ case: "profileDelete", value: { id: 9 } }).catch((error: unknown) => error);
    host.close();
    expect(await open).toMatchObject({ reason: "closed" });
  });

  it("answer questions and pings", async () => {
    const { host, device } = pair({
      onMessage: () => void device.send({ case: "profileList", value: { activeId: 3 } }),
    });
    const list = await settled(host.ask({ case: "request", value: { kind: RequestKind.PROFILE_LIST } }, "profileList"));
    expect(list).toMatchObject({ activeId: 3 });
    expect(await settled(host.ask({ case: "ping", value: { number: 7 } }, "ping"))).toMatchObject({ number: 7, reply: true });
  });
});

describe("transfers", () => {
  const collect = () => {
    const got: Uint8Array[] = [];
    return { got, onTransfer: (_: TransferBegin, content: Uint8Array) => (got.push(content), ResultCode.OK) };
  };

  it("move content of every size, two at a time in both directions", async () => {
    for (const length of [0, 1, 4088, 4089, 100_000]) {
      const { got, onTransfer } = collect();
      const { host } = pair({ onTransfer });
      const first = host.transfer(file(length), bytes(length)).done;
      const second = host.transfer(file(length), bytes(length)).done;
      expect(await settled(Promise.all([first, second]))).toEqual([ResultCode.OK, ResultCode.OK]);
      expect(got).toEqual([bytes(length), bytes(length)]);
    }
  });

  it("never have more than one window on the way", async () => {
    const { onTransfer } = collect();
    let raw = 0;
    let most = 0;
    const { host } = pair({ onTransfer, window: 8192 }, (frame, toDevice) => {
      if (toDevice && frame[1] === 1) {
        raw += frame.length - 16;
        most = Math.max(most, raw);
      } else if (!toDevice) {
        raw = 0;
      }
      return frame;
    });
    expect(await settled(host.transfer(file(50_000), bytes(50_000)).done)).toBe(ResultCode.OK);
    expect(most).toBeLessThanOrEqual(8192);
  });

  it("come through a link that damages and loses frames", async () => {
    let state = 0x4d42;
    const random = () => (state = (state * 1103515245 + 12345) & 0x7fffffff) / 0x7fffffff;
    const { got, onTransfer } = collect();
    const { host } = pair({ onTransfer }, (frame) => {
      const roll = random();
      if (roll < 0.05) {
        return null;
      }
      if (roll < 0.1) {
        const at = Math.floor(random() * frame.length);
        frame.set([(frame[at] ?? 0) ^ 0x10], at);
      }
      return frame;
    });
    const content = bytes(300_000);
    expect(await settled(host.transfer(file(content.length), content).done)).toBe(ResultCode.OK);
    expect(got).toHaveLength(1);
    expect(got[0]).toEqual(content);
  });

  it("come through the loss of any single frame", async () => {
    const content = bytes(70_000);
    for (const toDevice of [true, false]) {
      for (let lost = 1; lost <= 24; lost++) {
        const { got, onTransfer } = collect();
        let count = 0;
        const { host } = pair({ onTransfer }, (frame, direction) => (direction === toDevice && ++count === lost ? null : frame));
        expect(await settled(host.transfer(file(70_000), content).done), `${toDevice} ${lost}`).toBe(ResultCode.OK);
        expect(got.map((received) => crc32(received))).toEqual([crc32(content)]); // comparing the arrays takes seconds
      }
    }
  });

  it("are refused before the content and stopped by the sender", async () => {
    let raw = 0;
    const { host } = pair({ onTransferBegin: () => ResultCode.NO_SPACE, onTransfer: () => ResultCode.OK }, (frame) => {
      raw += frame[1] ?? 0;
      return frame;
    });
    expect(await settled(host.transfer(file(9000), bytes(9000)).done)).toBe(ResultCode.NO_SPACE);
    expect(raw).toBe(0);

    const { got, onTransfer } = collect();
    const other = pair({ onTransfer });
    const transfer = other.host.transfer(file(200_000), bytes(200_000));
    transfer.abort();
    expect(await settled(transfer.done)).toBe(ResultCode.ABORTED);
    expect(got).toHaveLength(0);
  });

  it("fail when the other side is gone", async () => {
    const { onTransfer } = collect();
    let left = 5;
    const { host } = pair({ onTransfer }, (frame) => (left-- > 0 ? frame : null));
    expect(await settled(host.transfer(file(90_000), bytes(90_000)).done)).toMatchObject({ reason: "timeout" });
  });
});

describe("limits", () => {
  it("are those of protocol.options", () => {
    const options = readFileSync(new URL("../../proto/moonbase/commander/v1/protocol.options", import.meta.url), "utf8");
    const limit = (field: string) =>
      Number(new RegExp(`^moonbase\\.commander\\.v1\\.${field.replace(".", "\\.")} max_(?:length|count|size):(\\d+)`, "m").exec(options)?.[1]);
    expect({
      profiles: limit("ProfileList.profiles"),
      profileName: limit("Profile.name"),
      mappings: limit("Profile.mappings"),
      faces: limit("Profile.faces"),
      widgets: limit("Profile.widgets"),
      label: limit("Mapping.label"),
      targetId: limit("Action.target_id"),
      parameter: limit("Action.parameter"),
      sourceId: limit("KeyFace.source_id"),
      stateControls: limit("StateUpdate.controls"),
      stateText: limit("ControlState.text"),
      channels: limit("SessionState.channels"),
      keyFileName: limit("KeyFile.name"),
      keyFilesPerMessage: limit("KeyFileList.files"),
      keyFileBytes: LIMITS.keyFileBytes,
      deviceName: limit("Settings.device_name"),
      ssid: limit("WifiJoin.ssid"),
      password: limit("WifiJoin.password"),
      releaseNotes: limit("ReleaseNotes.notes"),
      releaseNoteTitle: limit("ReleaseNote.title_pl"),
      releaseNoteText: limit("ReleaseNote.text_pl"),
      hostName: limit("FirmwareOffer.host_name"),
    }).toEqual(LIMITS);
  });

  it("cut a text between characters", () => {
    expect(fitText("Zażółć", 6)).toBe("Zażó");
    expect(textBytes("Zażó")).toBe(6);
    expect(fitText("ab🎥", 5)).toBe("ab");
    expect(fitText("ab", 5)).toBe("ab");
  });
});
