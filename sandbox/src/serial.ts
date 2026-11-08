import { HEADER_SIZE } from "@moonbase/commander-protocol";

export async function openSerial(onFrame: (frame: Uint8Array) => void): Promise<{
  write: (frame: Uint8Array) => void;
  close: () => Promise<void>;
}> {
  const serial = navigator.serial;
  if (serial === undefined) {
    throw new Error("Ta przeglądarka nie ma Web Serial.");
  }
  const port = await serial.requestPort();
  await port.open({ baudRate: 115200 });
  const reader = port.readable?.getReader();
  const writer = port.writable?.getWriter();
  if (reader === undefined || writer === undefined) {
    throw new Error("Port nie ma strumienia.");
  }

  let pending = new Uint8Array(0);
  let stopped = false;
  const pump = async () => {
    while (!stopped) {
      const { value, done } = await reader.read();
      if (done || value === undefined) {
        return;
      }
      const next = new Uint8Array(pending.length + value.length);
      next.set(pending);
      next.set(value, pending.length);
      pending = next;
      pending = takeFrames(pending, onFrame);
    }
  };
  void pump();

  return {
    write(frame: Uint8Array) {
      void writer.write(frame);
    },
    async close() {
      stopped = true;
      await reader.cancel();
      await writer.close();
      await port.close();
    },
  };
}

function takeFrames(buffer: Uint8Array, onFrame: (frame: Uint8Array) => void): Uint8Array {
  let rest = buffer;
  while (rest.length >= HEADER_SIZE) {
    const length = rest[4] | (rest[5] << 8);
    const total = HEADER_SIZE + length;
    if (length > 4096) {
      rest = rest.slice(1);
      continue;
    }
    if (rest.length < total) {
      return rest;
    }
    const frame = rest.slice(0, total);
    rest = rest.slice(total);
    onFrame(frame);
  }
  return rest;
}
