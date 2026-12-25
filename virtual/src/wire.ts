import { Link, type LinkOptions } from "@moonbase/commander-protocol";
import type { VirtualCommander } from "./device.js";

export type WireFault = "damage" | "lose";
type Direction = "toDevice" | "toHost";

/** The cable between a host and the virtual device. It can damage and lose frames, and it can be pulled out. */
export class VirtualWire {
  readonly host: Link;
  private readonly faults: Record<Direction, WireFault[]> = { toDevice: [], toHost: [] };
  private readonly deviceEnd: { receive: (frame: Uint8Array) => void; close: () => void };
  private connected = true;

  constructor(device: VirtualCommander, options: Omit<LinkOptions, "side" | "write"> = {}) {
    this.host = new Link({ ...options, side: "host", write: (frame) => this.carry("toDevice", frame) });
    this.deviceEnd = device.connect((frame) => this.carry("toHost", frame));
  }

  /** The next `count` frames in this direction are damaged or lost. */
  fail(direction: Direction, fault: WireFault, count = 1): void {
    this.faults[direction].push(...Array<WireFault>(count).fill(fault));
  }

  unplug(): void {
    this.connected = false;
    this.host.close();
    this.deviceEnd.close();
  }

  private carry(direction: Direction, frame: Uint8Array): void {
    const fault = this.faults[direction].shift();
    if (fault === "lose") {
      return;
    }
    const sent = frame.slice();
    if (fault === "damage") {
      sent.set([(sent.at(-1) ?? 0) ^ 0xff], sent.length - 1);
    }
    // Later, as on a real cable: an answer never comes inside the call that sends the question.
    queueMicrotask(() => {
      if (this.connected) {
        (direction === "toDevice" ? this.deviceEnd : this.host).receive(sent);
      }
    });
  }
}
