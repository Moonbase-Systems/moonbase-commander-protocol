export const KEY_NOTE_BASE = 36;
export const ENCODER_CC_BASE = 16;
export const FADER_CC_BASE = 32;
export const KEY_MAX = 8;
export const ENCODER_MAX = 15;
export const FADER_MAX = 7;
export const FADER_POSITION_MAX = 16383;

export type MidiEvent = {
  kind: "note_on" | "note_off" | "cc";
  channel: number;
  number: number;
  value: number;
};

function event(kind: MidiEvent["kind"], number: number, value: number): MidiEvent {
  return { kind, channel: 0, number, value };
}

export function mapKey(index: number, down: boolean): MidiEvent | null {
  if (index < 0 || index > KEY_MAX) {
    return null;
  }
  return down ? event("note_on", KEY_NOTE_BASE + index, 127) : event("note_off", KEY_NOTE_BASE + index, 0);
}

export function mapEncoder(index: number, value: number): MidiEvent | null {
  if (index < 0 || index > ENCODER_MAX || value < 0 || value > 127) {
    return null;
  }
  return event("cc", ENCODER_CC_BASE + index, value);
}

export function mapFader(index: number, position: number): MidiEvent | null {
  if (index < 0 || index > FADER_MAX || position < 0 || position > FADER_POSITION_MAX) {
    return null;
  }
  return event("cc", FADER_CC_BASE + index, position >> 7);
}

const PROJECTED = new Set(["keyEvent", "encoderEvent", "faderEvent"]);

export function projectsToMidi(messageCase: string | undefined): boolean {
  return messageCase !== undefined && PROJECTED.has(messageCase);
}
