import { create, toBinary, type MessageInitShape } from "@bufbuild/protobuf";
import { encodeEnvelope, encodeRawBody, FLAG_RAW } from "./envelope.js";
import {
  Action,
  BatteryState,
  ChargeSpeed,
  CommanderMessageSchema,
  DirectorMode,
  ErrorCode,
  KeyUiState,
  LinkMode,
  PortKind,
  PowerState,
  Role,
  TransportState,
  type CommanderMessage,
} from "./gen/protocol_pb.js";

type Init = MessageInitShape<typeof CommanderMessageSchema>;

export type ProtoCase = {
  name: string;
  seq: number;
  flags?: number;
  init: Init;
};

function message(init: Init): CommanderMessage {
  return create(CommanderMessageSchema, init);
}

export function encodeCase(entry: ProtoCase): Uint8Array {
  const body = toBinary(CommanderMessageSchema, message(entry.init));
  return encodeEnvelope(entry.flags ?? 0, entry.seq, body);
}

export const protoCases: ProtoCase[] = [
  {
    name: "hello_core",
    seq: 1,
    init: {
      body: {
        case: "hello",
        value: {
          role: Role.CORE,
          deviceId: new Uint8Array([0x01, 0x02, 0x03, 0x04]),
          keyCount: 3,
          fwVersion: 1,
          linkMode: LinkMode.USB_SERIAL,
          protocolVersion: 1,
        },
      },
    },
  },
  {
    name: "hello_ack",
    seq: 2,
    init: {
      body: {
        case: "helloAck",
        value: { protocolVersion: 1, accepted: true },
      },
    },
  },
  {
    name: "key_down",
    seq: 3,
    init: {
      body: { case: "keyEvent", value: { index: 1, down: true } },
    },
  },
  {
    name: "encoder_value",
    seq: 4,
    init: {
      body: {
        case: "encoderEvent",
        value: { index: 0, click: false, motion: { case: "value", value: 64 } },
      },
    },
  },
  {
    name: "fader_touch",
    seq: 5,
    init: {
      body: {
        case: "faderEvent",
        value: { index: 0, position: 8192, touch: true, stall: false },
      },
    },
  },
  {
    name: "power_limited",
    seq: 6,
    init: {
      body: {
        case: "powerVerdict",
        value: {
          state: PowerState.LIMITED,
          port: PortKind.DATA,
          contract: { millivolts: 5000, milliamps: 1500 },
          minSupplyWatts: 0,
        },
      },
    },
  },
  {
    name: "battery",
    seq: 7,
    init: {
      body: {
        case: "batteryStatus",
        value: {
          percent: 80,
          state: BatteryState.DISCHARGING,
          etaMinutes: 90,
          chargeSpeed: ChargeSpeed.NORMAL,
        },
      },
    },
  },
  {
    name: "key_face",
    seq: 8,
    init: {
      body: {
        case: "keyFace",
        value: { index: 1, state: KeyUiState.ACTIVE, iconId: 4, label: "Scena" },
      },
    },
  },
  {
    name: "screen_widgets",
    seq: 9,
    init: {
      body: {
        case: "screenWidgets",
        value: {
          activeScene: "Wywiad",
          nextScene: "Plansza",
          transport: TransportState.LIVE,
          levels: [{ channel: 0, level: 96 }],
          director: DirectorMode.AUTO,
          profileName: "Studio",
          power: {
            state: PowerState.FULL,
            port: PortKind.PD,
            contract: { millivolts: 20000, milliamps: 3000 },
          },
          battery: { percent: 100, state: BatteryState.FULL, etaMinutes: 0, chargeSpeed: ChargeSpeed.FAST },
          link: LinkMode.USB_SERIAL,
          batteryPresent: true,
        },
      },
    },
  },
  {
    name: "profile_store",
    seq: 10,
    init: {
      body: {
        case: "profileStore",
        value: {
          profile: {
            id: 2,
            name: "Nagranie",
            mappings: [{ controlId: 1, action: Action.RECALL_SCENE, parameter: 3 }],
          },
        },
      },
    },
  },
  {
    name: "asset_begin",
    seq: 11,
    init: {
      body: {
        case: "assetBegin",
        value: { assetId: 7, totalLength: 1200, crc32: 0x11223344, name: "icon" },
      },
    },
  },
  {
    name: "firmware_begin",
    seq: 12,
    init: {
      body: {
        case: "firmwareUpdateBegin",
        value: { totalLength: 65536, crc32: 0x89abcdef, fwVersion: 0x00010002 },
      },
    },
  },
  {
    name: "error_bad_crc",
    seq: 13,
    init: {
      body: { case: "error", value: { code: ErrorCode.BAD_CRC, detail: 0 } },
    },
  },
];

export function rawChunkFrame(): Uint8Array {
  const body = encodeRawBody(0x100, new Uint8Array([0xaa, 0xbb]));
  return encodeEnvelope(FLAG_RAW, 14, body);
}

export function unknownFieldFrame(): Uint8Array {
  const hello = encodeCase(protoCases[0]);
  const decodedLength = hello[4] | (hello[5] << 8);
  const body = hello.slice(8, 8 + decodedLength);
  const extended = new Uint8Array(body.length + 3);
  extended.set(body, 0);
  extended[body.length] = 0xf0;
  extended[body.length + 1] = 0x01;
  extended[body.length + 2] = 0x01;
  return encodeEnvelope(0, 15, extended);
}

export function unknownOneofFrame(): Uint8Array {
  return encodeEnvelope(0, 16, new Uint8Array([0xf0, 0x01, 0x01]));
}

export function badCrcFrame(): Uint8Array {
  const frame = encodeCase(protoCases[0]);
  const broken = new Uint8Array(frame);
  broken[6] ^= 0xff;
  return broken;
}

export function truncatedFrame(): Uint8Array {
  return encodeCase(protoCases[0]).slice(0, 4);
}
