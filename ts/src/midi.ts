import { ActionKind } from "./gen/protocol_pb.js";

/** Keys of the deck */
export const KEY_NOTE_BASE = 36;
/** Keys of the core */
export const CORE_KEY_NOTE_BASE = 45;
/** Keys of the encoder deck */
export const ENCODER_DECK_KEY_NOTE_BASE = 53;
export const ENCODER_CC_BASE = 16;
export const FADER_CC_BASE = 32;
export const KEY_MAX = 8;
export const CORE_KEY_MAX = 7;
export const ENCODER_DECK_KEY_MAX = 2;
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

function note(number: number, down: boolean): MidiEvent {
  return down ? event("note_on", number, 127) : event("note_off", number, 0);
}

export function mapKey(index: number, down: boolean): MidiEvent | null {
  return index < 0 || index > KEY_MAX ? null : note(KEY_NOTE_BASE + index, down);
}

export function mapCoreKey(index: number, down: boolean): MidiEvent | null {
  return index < 0 || index > CORE_KEY_MAX ? null : note(CORE_KEY_NOTE_BASE + index, down);
}

export function mapEncoderDeckKey(index: number, down: boolean): MidiEvent | null {
  return index < 0 || index > ENCODER_DECK_KEY_MAX ? null : note(ENCODER_DECK_KEY_NOTE_BASE + index, down);
}

const DEVICE_ACTIONS = new Set([
  ActionKind.PROFILE,
  ActionKind.PROFILE_NEXT,
  ActionKind.KEY_PAGE,
  ActionKind.KEY_PAGE_NEXT,
  ActionKind.ENCODER_BANK_NEXT,
  ActionKind.SESSION_LAYOUT,
  ActionKind.SCREEN_VIEW,
  ActionKind.BRIGHTNESS,
  ActionKind.BRIGHTNESS_AUTO_TOGGLE,
]);

/** The device does these itself. A key with one of them, on a press or on a hold, sends no MIDI. */
export function isDeviceAction(kind: ActionKind): boolean {
  return DEVICE_ACTIONS.has(kind);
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
