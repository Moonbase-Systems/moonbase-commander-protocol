import { create, toBinary, type MessageInitShape } from "@bufbuild/protobuf";
import { encodeEnvelope, encodeRawBody, FLAG_RAW } from "./envelope.js";
import {
  ActionKind,
  BatteryState,
  ChargeSpeed,
  CommanderMessageSchema,
  ControlKind,
  Curve,
  DeckIdle,
  DeckStart,
  DemoContent,
  DemoFaders,
  DemoScene,
  DirectorMode,
  Edge,
  FaceKind,
  Feature,
  FileFormat,
  Gesture,
  KeyUiState,
  KeyCaptions,
  Language,
  LinkMode,
  LinkRoute,
  LockCodeState,
  LockKind,
  ModuleFault,
  ModuleState,
  ModuleType,
  OutputState,
  PairingState,
  Playback,
  PortKind,
  PowerState,
  ProfileSchema,
  ProjectKind,
  ProjectPhase,
  RequestKind,
  RestartReason,
  ResultCode,
  RingStyle,
  Role,
  SessionLayout,
  StartSound,
  StartStyle,
  StartTest,
  Theme,
  TourTopic,
  UpdateState,
  WidgetKind,
} from "./gen/protocol_pb.js";
import { crc32 } from "./transfer.js";

type Body = NonNullable<MessageInitShape<typeof CommanderMessageSchema>["body"]>;

export type ProtoCase = { name: string; seq: number; body: Body };

const uid = (last: number): Uint8Array => new Uint8Array([0xe4, 0x62, 0x31, 0x04, 0x8b, 0x2f, 0x11, last]);
const core = uid(0x01);
const deck = uid(0x02);
const strip = uid(0x03);
const bay = uid(0x04);
const icon = new Uint8Array([0x9f, 0x86, 0xd0, 0x81, 0x88, 0x4c, 0x7d, 0x65]);
const camera = "3f0c8a52-6d1e-4b7a-9c55-0e2f7b1d9a44";
const scene = "b7a1d6f0-2c3e-4f58-8a90-5d4c3b2a1908";

const key = (index: number) => ({ moduleUid: deck, kind: ControlKind.KEY, index });
const encoder = (index: number) => ({ moduleUid: strip, kind: ControlKind.ENCODER, index });
const fader = { moduleUid: strip, kind: ControlKind.FADER, index: 0 };

/** A small profile with every kind of field. It travels as the content of a transfer. */
export function profileContent(): Uint8Array {
  return toBinary(
    ProfileSchema,
    create(ProfileSchema, {
      id: 2,
      name: "Nagranie",
      revision: 7,
      color: 0xffb020,
      keyPages: 2,
      layout: SessionLayout.CUSTOM,
      mappings: [
        {
          control: key(0),
          page: 1,
          gesture: Gesture.PRESS,
          action: { kind: ActionKind.SCENE_TO_PROGRAM, targetId: scene },
          label: "Wywiad",
          color: 0x33cc66,
        },
        {
          control: key(1),
          gesture: Gesture.HOLD,
          action: { kind: ActionKind.STREAM_STOP },
          label: "Stop",
          holdMs: 1000,
        },
        {
          control: encoder(1),
          gesture: Gesture.TURN,
          action: { kind: ActionKind.EFFECT_PARAMETER, targetId: camera, number: 1, parameter: "threshold" },
          label: "Próg",
          range: { min: -600, max: 0, step: 5, curve: Curve.LINEAR },
        },
        {
          control: fader,
          gesture: Gesture.MOVE,
          action: { kind: ActionKind.CHANNEL_VOLUME, targetId: camera },
          label: "Mikrofon",
          range: { min: -600, max: 60, step: 1, curve: Curve.AUDIO },
        },
      ],
      faces: [
        {
          control: key(0),
          page: 1,
          kind: FaceKind.CAMERA,
          label: "Kamera 1",
          sourceId: camera,
          refreshMs: 1000,
        },
        {
          control: key(1),
          kind: FaceKind.ANIMATED_ICON,
          label: "Stop",
          fileOff: icon,
          fileOn: icon,
          playback: Playback.ON_PRESS,
          color: 0xff3344,
        },
      ],
      widgets: [{ kind: WidgetKind.SCENES, column: 0, row: 0, columns: 4, rows: 2 }],
    }),
  );
}

const bodies: Array<[string, Body]> = [
  [
    "hello",
    {
      case: "hello",
      value: {
        role: Role.CORE,
        deviceUid: core,
        name: "Commander",
        fwVersion: 0x00020001,
        linkMode: LinkMode.USB_SERIAL,
        protocolVersion: 2,
        features: [Feature.RESET_DECKS, Feature.DEMO_CONTROL],
      },
    },
  ],
  ["hello_ack", { case: "helloAck", value: { protocolVersion: 2, accepted: true, unixTimeMs: 1798070400000n } }],
  ["result_conflict", { case: "result", value: { requestSeq: 41, code: ResultCode.CONFLICT, detail: 7 } }],
  ["request_inventory", { case: "request", value: { kind: RequestKind.INVENTORY } }],
  ["ping", { case: "ping", value: { number: 9, reply: true } }],
  ["key_down", { case: "keyEvent", value: { control: key(4), down: true, page: 1 } }],
  ["key_held", { case: "keyEvent", value: { control: key(4), down: true, held: true, page: 1 } }],
  ["encoder_turn", { case: "encoderEvent", value: { control: encoder(0), delta: -3 } }],
  ["fader_touch", { case: "faderEvent", value: { control: fader, position: 8192, touch: true } }],
  ["key_page", { case: "keyPage", value: { moduleUid: deck, page: 1, visible: true } }],
  [
    "state_update",
    {
      case: "stateUpdate",
      value: {
        controls: [
          { control: key(0), page: 1, value: { case: "key", value: { state: KeyUiState.ACTIVE, onProgram: true } } },
          {
            control: encoder(1),
            value: { case: "encoder", value: { value: 64, style: RingStyle.CENTER } },
            color: 0,
            text: "L 0",
          },
          {
            control: fader,
            value: { case: "fader", value: { position: 12000, muted: true } },
            color: 0x33cc66,
            text: "-6,0 dB",
          },
        ],
      },
    },
  ],
  ["levels", { case: "levels", value: { levels: [{ slot: 0, left: 96, right: 90 }, { slot: 1, left: 12 }] } }],
  [
    "session_state",
    {
      case: "sessionState",
      value: {
        activeScene: "Wywiad",
        nextScene: "Plansza",
        stream: { state: OutputState.LIVE, elapsedS: 3725 },
        recording: { state: OutputState.IDLE },
        director: { mode: DirectorMode.AUTO, reason: "Mówi osoba 2", countdownMs: 2400 },
        channels: [
          { label: "Mikrofon", color: 0x33cc66 },
          { label: "Muzyka", muted: true },
        ],
        hostTheme: Theme.LIGHT,
      },
    },
  ],
  [
    "inventory",
    {
      case: "inventory",
      value: {
        modules: [
          { uid: core, type: ModuleType.CORE, state: ModuleState.READY, fwVersion: 0x00020001, keyCount: 8 },
          {
            uid: strip,
            type: ModuleType.STRIP_CHANNEL,
            state: ModuleState.READY,
            edge: Edge.RIGHT,
            position: 0,
            fwVersion: 0x00020000,
            hwRevision: 1,
            encoderCount: 2,
            faderCount: 1,
          },
          { uid: bay, type: ModuleType.BAY, state: ModuleState.READY, edge: Edge.LEFT, position: 0 },
          {
            uid: deck,
            type: ModuleType.DECK,
            state: ModuleState.STARTING,
            edge: Edge.LEFT,
            bayUid: bay,
            baySlot: 1,
            keyCount: 9,
          },
        ],
      },
    },
  ],
  [
    "module_stall",
    {
      case: "moduleEvent",
      value: {
        module: { uid: strip, type: ModuleType.STRIP_CHANNEL, state: ModuleState.FAULT, edge: Edge.RIGHT },
        fault: ModuleFault.FADER_STALL,
      },
    },
  ],
  ["identify", { case: "identify", value: { moduleUid: strip, durationMs: 3000 } }],
  [
    "profile_list",
    { case: "profileList", value: { profiles: [{ id: 2, name: "Nagranie", revision: 7, color: 0xffb020 }], activeId: 2 } },
  ],
  ["profile_read", { case: "profileRead", value: { id: 2 } }],
  ["profile_delete", { case: "profileDelete", value: { id: 3 } }],
  ["profile_activate", { case: "profileActivate", value: { id: 2 } }],
  [
    "transfer_key_file",
    {
      case: "transferBegin",
      value: {
        transferId: 5,
        totalLength: 30397,
        crc32: 0x11223344,
        content: { case: "keyFile", value: { id: icon, format: FileFormat.GIF, name: "stop", length: 30397 } },
      },
    },
  ],
  [
    "transfer_profile",
    {
      case: "transferBegin",
      value: {
        transferId: 6,
        totalLength: profileContent().length,
        crc32: crc32(profileContent()),
        content: { case: "profile", value: { id: 2, baseRevision: 6 } },
      },
    },
  ],
  [
    "transfer_still",
    {
      case: "transferBegin",
      value: {
        transferId: 7,
        totalLength: 4153,
        crc32: 0x89abcdef,
        content: { case: "still", value: { sourceId: camera, number: 120 } },
      },
    },
  ],
  [
    "transfer_firmware",
    {
      case: "transferBegin",
      value: {
        transferId: 8,
        totalLength: 65536,
        crc32: 0x89abcdef,
        content: {
          case: "firmware",
          value: {
            moduleType: ModuleType.STRIP_CHANNEL,
            fwVersion: 0x00020001,
            signature: Uint8Array.from({ length: 64 }, (_, index) => index),
            oldestAllowed: 0x00020000,
          },
        },
      },
    },
  ],
  ["transfer_progress", { case: "transferProgress", value: { transferId: 5, received: 16384, window: 8192 } }],
  ["transfer_end", { case: "transferEnd", value: { transferId: 5, code: ResultCode.OK } }],
  [
    "key_file_list",
    {
      case: "keyFileList",
      value: { files: [{ id: icon, format: FileFormat.GIF, name: "stop", length: 30397 }], freeBytes: 7340032, total: 1 },
    },
  ],
  ["key_file_delete", { case: "keyFileDelete", value: { id: icon } }],
  ["firmware_install", { case: "firmwareInstall", value: { moduleUid: strip, fwVersion: 0x00020001 } }],
  [
    "firmware_status",
    {
      case: "firmwareStatus",
      value: { moduleUid: strip, state: UpdateState.WRITING, percent: 42, fwVersion: 0x00020001 },
    },
  ],
  [
    "power_limited",
    {
      case: "powerStatus",
      value: {
        state: PowerState.LIMITED,
        port: PortKind.DATA,
        contract: { millivolts: 5000, milliamps: 1500 },
        edges: [
          { edge: Edge.LEFT, enabled: true, budgetPercent: 35 },
          { edge: Edge.RIGHT, enabled: false },
        ],
      },
    },
  ],
  [
    "battery",
    {
      case: "batteryStatus",
      value: {
        moduleUid: deck,
        percent: 80,
        state: BatteryState.DISCHARGING,
        etaMinutes: 90,
        chargeSpeed: ChargeSpeed.NORMAL,
      },
    },
  ],
  // sounds is false on purpose: a present field with the default value must reach the wire.
  ["settings", { case: "settings", value: { brightnessPercent: 70, sounds: false, language: Language.POLISH, theme: Theme.HOST } }],
  ["fader_calibrate", { case: "faderCalibrate", value: { control: fader } }],
  ["factory_reset", { case: "factoryReset", value: { settings: true, profiles: true, decks: true } }],
  [
    "wifi_scan",
    { case: "wifiScan", value: { networks: [{ ssid: "Studio", rssiDbm: -61, secured: true, saved: true }] } },
  ],
  ["wifi_join", { case: "wifiJoin", value: { ssid: "Studio", password: "example-password" } }],
  ["wifi_forget", { case: "wifiForget", value: { ssid: "Studio" } }],
  [
    "wifi_status",
    {
      case: "wifiStatus",
      value: { connected: true, ssid: "Studio", rssiDbm: -61, address: "192.0.2.10", route: LinkRoute.LAN },
    },
  ],
  [
    "route_settings",
    {
      case: "routeSettings",
      value: { order: [LinkRoute.CABLE, LinkRoute.LAN, LinkRoute.WEBRTC], disabled: [LinkRoute.RELAY] },
    },
  ],
  [
    "pairing_offer",
    {
      case: "pairingOffer",
      value: { publicKey: Uint8Array.from({ length: 65 }, (_, index) => (index === 0 ? 4 : index)), name: "Studio" },
    },
  ],
  ["pairing_status", { case: "pairingStatus", value: { state: PairingState.OFFERED, secondsLeft: 60 } }],
  [
    "pairing_list",
    { case: "pairingList", value: { pairings: [{ id: icon, name: "Studio", lastSeenMs: 1798070400000n }] } },
  ],
  ["pairing_remove", { case: "pairingRemove", value: { id: icon } }],
  [
    "diagnostics",
    {
      case: "diagnostics",
      value: {
        uptimeS: 3600,
        freeHeap: 180000,
        framesIn: 1200,
        framesOut: 5400,
        crcErrors: 1,
        modules: [{ moduleUid: strip, frames: 90000, crcErrors: 2, retries: 2 }],
      },
    },
  ],
  [
    "settings_deck",
    {
      case: "settings",
      value: { deckIdle: DeckIdle.DIM, deckIdleMinutes: 0, deckShowsPercent: true, deckShowsTime: false, deckShowsSpeed: true },
    },
  ],
  [
    "versions",
    {
      case: "versions",
      value: {
        modules: [
          {
            moduleUid: core,
            fwVersion: 0x00010400,
            buildCommit: 0xa3f91c2b,
            buildTime: 1798070400,
            previousFwVersion: 0x00010302,
            runningCopy: 1,
            oldestAllowed: 0x00010300,
            radioFwVersion: 0x00020301,
          },
          {
            moduleUid: strip,
            fwVersion: 0x00010302,
            buildCommit: 0x77c0e1b4,
            buildTime: 1796428800,
            buildModified: true,
            neededFwVersion: 0x00010400,
            faderFwVersion: 0x00020100,
            faderProtocol: 0x0600,
          },
        ],
      },
    },
  ],
  [
    "settings_start",
    {
      case: "settings",
      value: {
        startStyle: StartStyle.TELEMETRY,
        deckStart: DeckStart.AS_CORE,
        faderSweep: false,
        startSound: StartSound.PULSE,
        demoContent: DemoContent.GUIDE,
        demoSound: true,
        hints: false,
        reduceMotion: true,
        keyCaptions: KeyCaptions.BRIEFLY,
        brightnessSensitivity: 65,
      },
    },
  ],
  [
    "transfer_notes",
    {
      case: "transferBegin",
      value: {
        transferId: 9,
        totalLength: 412,
        crc32: 0x89abcdef,
        content: {
          case: "notes",
          value: {
            fwVersion: 0x00010500,
            oldestAllowed: 0x00010400,
            signature: Uint8Array.from({ length: 64 }, (_, index) => 64 - index),
          },
        },
      },
    },
  ],
  [
    "transfer_temporary_profile",
    {
      case: "transferBegin",
      value: {
        transferId: 11,
        totalLength: profileContent().length,
        crc32: crc32(profileContent()),
        content: { case: "profile", value: { temporary: true } },
      },
    },
  ],
  [
    "firmware_offer",
    { case: "firmwareOffer", value: { fwVersion: 0x00010500, durationS: 240, moduleCount: 7, hostName: "Studio" } },
  ],
  ["firmware_answer", { case: "firmwareAnswer", value: { fwVersion: 0x00010500, accepted: true } }],
  ["firmware_go_back", { case: "firmwareGoBack", value: {} }],
  ["demo_start", { case: "demoStart", value: { content: DemoContent.SHOW, sound: true, shopMode: true } }],
  ["demo_stop", { case: "demoStop", value: {} }],
  ["demo_control_scene", { case: "demoControl", value: { control: { case: "scene", value: DemoScene.CHASE } } }],
  ["demo_control_faders", { case: "demoControl", value: { control: { case: "faders", value: DemoFaders.MIRROR } } }],
  ["demo_control_next", { case: "demoControl", value: { control: { case: "next", value: true } } }],
  [
    "demo_state",
    {
      case: "demoState",
      value: { content: DemoContent.SHOW, scene: DemoScene.WAVE, sound: true, shopMode: true, shopCodeSet: true, faders: DemoFaders.FREE },
    },
  ],
  [
    "unlock_challenge",
    {
      case: "unlockChallenge",
      value: {
        nonce: Uint8Array.from({ length: 16 }, (_, index) => index),
        salt: Uint8Array.from({ length: 16 }, (_, index) => 0xf0 + index),
        serviceNonce: Uint8Array.of(1, 2, 3, 4, 5),
        pauseS: 30,
      },
    },
  ],
  [
    "unlock_pairing",
    {
      case: "unlock",
      value: { proof: { case: "pairing", value: { pairingId: icon, mac: new Uint8Array(32).fill(0xa5) } } },
    },
  ],
  ["unlock_recovery", { case: "unlock", value: { proof: { case: "recovery", value: new Uint8Array(32).fill(0x5a) } } }],
  ["unlock_service", { case: "unlock", value: { proof: { case: "service", value: new Uint8Array(64).fill(0x3c) } } }],
  ["tour_state", { case: "tourState", value: { topic: TourTopic.LIVE_SCENE, step: 8, steps: 9 } }],
  ["tour_stop", { case: "tourStop", value: {} }],
  ["tour_start", { case: "tourStart", value: { whole: true } }],
  // 0 minutes on purpose: a present field with the default value must reach the wire.
  ["lock_change", { case: "lockChange", value: { minutes: 0, now: true } }],
  ["lock_state", { case: "lockState", value: { kind: LockKind.PATTERN, minutes: 15, locked: true, trusted: true } }],
  [
    "unlock_keep_lock",
    {
      case: "unlock",
      value: {
        proof: { case: "pairing", value: { pairingId: icon, mac: new Uint8Array(32).fill(0x5a) } },
        keepLock: true,
      },
    },
  ],
  ["project_request", { case: "projectRequest", value: { kind: ProjectKind.TOUR, open: true } }],
  ["project_status", { case: "projectStatus", value: { kind: ProjectKind.TOUR, phase: ProjectPhase.READY } }],
  ["project_offer", { case: "projectOffer", value: { kind: ProjectKind.TOUR, open: true } }],
  [
    "session_rehearsal",
    {
      case: "sessionState",
      value: {
        activeScene: "Wywiad",
        stream: { state: OutputState.IDLE },
        recording: { state: OutputState.IDLE },
        rehearsal: { stream: { state: OutputState.LIVE, elapsedS: 12 }, recording: { state: OutputState.IDLE } },
      },
    },
  ],
  [
    "device_log",
    {
      case: "deviceLog",
      value: {
        uptimeS: 11520,
        lastRestart: RestartReason.UPDATE,
        lastRestartTime: 1798070400,
        restartsAfterFault: 1,
        lastFailedTest: StartTest.RADIO,
        lastFailedTestTime: 1797033600,
        rollbacks: 1,
        hardwareTestTime: 1798074000,
        hardwareTestWarnings: 1,
      },
    },
  ],
  ["lock_code_status", { case: "lockCodeStatus", value: { state: LockCodeState.RIGHT, secondsLeft: 60 } }],
];

export const protoCases: ProtoCase[] = bodies.map(([name, body], index) => ({ name, seq: index + 1, body }));

/** The case at `index`: a wrong number is an error here and not an empty frame later. */
function protoCase(index: number): ProtoCase {
  const entry = protoCases[index];
  if (entry === undefined) {
    throw new Error(`no case ${index}`);
  }
  return entry;
}

export function encodeCase(entry: ProtoCase): Uint8Array {
  return encodeEnvelope(0, entry.seq, toBinary(CommanderMessageSchema, create(CommanderMessageSchema, { body: entry.body })));
}

/** The first case: `Hello` of the core. */
export function helloFrame(): Uint8Array {
  return encodeCase(protoCase(0));
}

export function rawChunkFrame(): Uint8Array {
  return encodeEnvelope(FLAG_RAW, 100, encodeRawBody(5, 0x100, new Uint8Array([0xaa, 0xbb])));
}

/** Field 1000, varint 1: a field that this version does not know. */
const UNKNOWN_FIELD = new Uint8Array([0xc0, 0x3e, 0x01]);

export function unknownFieldFrame(): Uint8Array {
  const hello = helloFrame().slice(8);
  const body = new Uint8Array(hello.length + UNKNOWN_FIELD.length);
  body.set(hello);
  body.set(UNKNOWN_FIELD, hello.length);
  return encodeEnvelope(0, 101, body);
}

export function unknownOneofFrame(): Uint8Array {
  return encodeEnvelope(0, 102, UNKNOWN_FIELD);
}

export function badCrcFrame(): Uint8Array {
  const frame = helloFrame();
  frame.set([(frame[6] ?? 0) ^ 0xff], 6);
  return frame;
}

export function truncatedFrame(): Uint8Array {
  return helloFrame().slice(0, 4);
}

/** Noise, a frame, a damaged frame, half a frame and again a whole one: what a receiver on USB has to survive. */
export function streamBytes(): Uint8Array {
  const [first, second, third] = [encodeCase(protoCase(3)), encodeCase(protoCase(4)), encodeCase(protoCase(5))];
  const parts = [new Uint8Array([0x00, 0xff, 0x01]), first, badCrcFrame(), second.slice(0, 9), third];
  const out = new Uint8Array(parts.reduce((sum, part) => sum + part.length, 0));
  let at = 0;
  for (const part of parts) {
    out.set(part, at);
    at += part.length;
  }
  return out;
}

/** Every file of vectors/, without the extension. */
export function vectorFiles(): Record<string, Uint8Array> {
  return {
    ...Object.fromEntries(protoCases.map((entry) => [entry.name, encodeCase(entry)])),
    raw_chunk: rawChunkFrame(),
    hello_unknown_field: unknownFieldFrame(),
    unknown_oneof: unknownOneofFrame(),
    bad_crc: badCrcFrame(),
    truncated: truncatedFrame(),
    stream: streamBytes(),
    profile_content: profileContent(),
  };
}
