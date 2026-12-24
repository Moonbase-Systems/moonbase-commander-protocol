import { FrameStream, STREAM_IDLE_MS, type Envelope } from "@moonbase/commander-protocol";

export async function openSerial(onFrame: (frame: Envelope) => void): Promise<{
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

  const stream = new FrameStream();
  let silence: ReturnType<typeof setTimeout> | undefined;
  let stopped = false;
  const pump = async () => {
    while (!stopped) {
      const { value, done } = await reader.read();
      if (done || value === undefined) {
        return;
      }
      stream.push(value).forEach(onFrame);
      clearTimeout(silence);
      silence = setTimeout(() => stream.idle().forEach(onFrame), STREAM_IDLE_MS);
    }
  };
  void pump();

  return {
    write(frame: Uint8Array) {
      void writer.write(frame);
    },
    async close() {
      stopped = true;
      clearTimeout(silence);
      await reader.cancel();
      await writer.close();
      await port.close();
    },
  };
}
