import { create } from "@bufbuild/protobuf";
import {
  ActionKind,
  ControlKind,
  Gesture,
  LIMITS,
  ModuleType,
  ProfileSchema,
  SessionLayout,
  textBytes,
  type Module,
  type Profile,
} from "@moonbase/commander-protocol";

const HOLD_MS = 1000;

/** The factory row of six keys of the core and its two side keys. */
export function factoryProfile(modules: Module[]): Profile {
  const core = modules.find((module) => module.type === ModuleType.CORE);
  const keys: Array<[ActionKind, string, Gesture]> = [
    [ActionKind.SCENE_PREVIOUS, "Poprzednia", Gesture.PRESS],
    [ActionKind.SCENE_NEXT, "Następna", Gesture.PRESS],
    [ActionKind.PREVIEW_TO_PROGRAM, "Na Program", Gesture.PRESS],
    [ActionKind.DIRECTOR_MODE_TOGGLE, "Automat", Gesture.PRESS],
    [ActionKind.RECORDING_TOGGLE, "Nagranie", Gesture.HOLD],
    [ActionKind.STREAM_TOGGLE, "Transmisja", Gesture.HOLD],
    [ActionKind.MASTER_MUTE, "Mute", Gesture.PRESS],
    [ActionKind.SCREEN_VIEW, "Moc", Gesture.PRESS],
  ];
  return create(ProfileSchema, {
    id: 1,
    name: "Fabryczny",
    revision: 1,
    keyPages: 1,
    layout: SessionLayout.FACTORY,
    mappings: keys.map(([kind, label, gesture], index) => ({
      control: { moduleUid: core?.uid, kind: ControlKind.KEY, index },
      gesture,
      action: { kind },
      label,
      holdMs: gesture === Gesture.HOLD ? HOLD_MS : 0,
    })),
  });
}

/** nanopb of the real device refuses a text or a list over the limit, so the virtual one does it too. */
export function profileFits(profile: Profile): boolean {
  const texts: Array<[string, number]> = [[profile.name, LIMITS.profileName]];
  for (const mapping of profile.mappings) {
    texts.push(
      [mapping.label, LIMITS.label],
      [mapping.action?.targetId ?? "", LIMITS.targetId],
      [mapping.action?.parameter ?? "", LIMITS.parameter],
    );
  }
  for (const face of profile.faces) {
    texts.push([face.label, LIMITS.label], [face.sourceId, LIMITS.sourceId]);
  }
  return (
    profile.mappings.length <= LIMITS.mappings &&
    profile.faces.length <= LIMITS.faces &&
    profile.widgets.length <= LIMITS.widgets &&
    texts.every(([text, max]) => textBytes(text) <= max)
  );
}
