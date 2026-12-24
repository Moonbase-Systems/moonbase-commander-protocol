export type SerialSession = { write: (frame: Uint8Array) => void; close: () => Promise<void> };

/** Opens a port of the user's choice. The bytes come in the pieces in which the port gives them. */
export async function openSerial(onBytes: (chunk: Uint8Array) => void, onLost: () => void): Promise<SerialSession> {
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

  const pump = async () => {
    try {
      for (;;) {
        const { value, done } = await reader.read();
        if (done || value === undefined) {
          break;
        }
        onBytes(value);
      }
    } catch {
      // The cable is out. The host learns it from onLost, as with a normal end.
    }
    onLost();
  };
  void pump();

  return {
    write: (frame) => void writer.write(frame).catch(onLost),
    async close() {
      await reader.cancel().catch(() => {});
      await writer.close().catch(() => {});
      await port.close().catch(() => {});
    },
  };
}
