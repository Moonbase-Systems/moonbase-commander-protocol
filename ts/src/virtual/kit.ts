import { create, type MessageInitShape } from "@bufbuild/protobuf";
import { Edge, ModuleSchema, ModuleState, ModuleType, type Module } from "../index.js";

/** Firmware 0.2.0 in every virtual module. */
export const VIRTUAL_FIRMWARE = 0x000200;
/** The oldest version that the virtual modules still take. */
export const VIRTUAL_OLDEST = 0x000100;

const CONTROLS: Record<ModuleType, { keyCount?: number; encoderCount?: number; faderCount?: number }> = {
  [ModuleType.UNSPECIFIED]: {},
  [ModuleType.CORE]: { keyCount: 8 },
  [ModuleType.DECK]: { keyCount: 9 },
  [ModuleType.STRIP_MASTER]: { encoderCount: 2, faderCount: 1 },
  [ModuleType.STRIP_CHANNEL]: { encoderCount: 2, faderCount: 1 },
  [ModuleType.ENCODER_DECK]: { encoderCount: 4, keyCount: 3 },
  [ModuleType.BAY]: {},
};

export function virtualUid(number: number): Uint8Array {
  return new Uint8Array([0x4d, 0x42, 0, 0, 0, 0, number >> 8, number & 0xff]);
}

export function virtualModule(type: ModuleType, number: number, place: MessageInitShape<typeof ModuleSchema> = {}): Module {
  return create(ModuleSchema, {
    uid: virtualUid(number),
    type,
    state: ModuleState.READY,
    fwVersion: VIRTUAL_FIRMWARE,
    hwRevision: 1,
    ...CONTROLS[type],
    ...place,
  });
}

/** `core`, a bay with the deck and the encoder deck on the left, the master and four channels on the right. */
export function fullKit(): Module[] {
  const bayUid = virtualUid(2);
  return [
    virtualModule(ModuleType.CORE, 1),
    virtualModule(ModuleType.BAY, 2, { edge: Edge.LEFT, position: 1 }),
    virtualModule(ModuleType.DECK, 3, { edge: Edge.LEFT, position: 1, bayUid, baySlot: 0 }),
    virtualModule(ModuleType.ENCODER_DECK, 4, { edge: Edge.LEFT, position: 1, bayUid, baySlot: 1 }),
    virtualModule(ModuleType.STRIP_MASTER, 5, { edge: Edge.RIGHT, position: 1 }),
    ...[2, 3, 4, 5].map((position) =>
      virtualModule(ModuleType.STRIP_CHANNEL, 4 + position, { edge: Edge.RIGHT, position }),
    ),
  ];
}

export function uidText(uid: Uint8Array): string {
  return [...uid].map((byte) => byte.toString(16).padStart(2, "0")).join("");
}
