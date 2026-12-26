/** Limits of protocol.options that a sender has to keep. nanopb refuses the whole message when one is exceeded. */
export const LIMITS = {
  profiles: 8,
  profileName: 32,
  mappings: 128,
  faces: 72,
  widgets: 12,
  label: 24,
  targetId: 40,
  parameter: 24,
  sourceId: 40,
  stateControls: 32,
  stateText: 24,
  channels: 8,
  keyFileName: 32,
  keyFilesPerMessage: 32,
  keyFileBytes: 1024 * 1024,
  deviceName: 32,
  ssid: 32,
  password: 64,
  releaseNotes: 8,
  releaseNoteTitle: 48,
  releaseNoteText: 160,
  hostName: 32,
} as const;

const encoder = new TextEncoder();

/** Length on the wire: Polish letters take two bytes. */
export function textBytes(text: string): number {
  return encoder.encode(text).length;
}

/** Cuts a text to `max` bytes of UTF-8, between two characters. */
export function fitText(text: string, max: number): string {
  let bytes = 0;
  let end = 0;
  for (const character of text) {
    bytes += textBytes(character);
    if (bytes > max) {
      return text.slice(0, end);
    }
    end += character.length;
  }
  return text;
}
