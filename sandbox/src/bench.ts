import { create, fromBinary, toBinary } from "@bufbuild/protobuf";
import {
  Action,
  CommanderMessageSchema,
  DirectorMode,
  KeyUiState,
  LinkMode,
  PortKind,
  PowerState,
  Role,
  TransportState,
  decodeEnvelope,
  encodeEnvelope,
  mapKey,
  projectsToMidi,
  type CommanderMessage,
} from "@moonbase/commander-protocol";

const powerLabel: Record<number, string> = {
  [PowerState.FULL]: "Pełna moc",
  [PowerState.LIMITED]: "Moc z ograniczeniem",
  [PowerState.PD_REQUIRED]: "Wymagany zasilacz PD",
  [PowerState.PD_TOO_WEAK]: "Za słaby kontrakt PD",
};

export type BenchView = {
  log: string;
  faces: string[];
  power: string;
  profile: string;
  scene: string;
  error: string;
  midi: string;
  serial: string;
  midiOn: boolean;
};

type Listener = (view: BenchView) => void;

export class Bench {
  private seq = 1;
  private lines: string[] = [];
  private faces = ["—", "—", "—"];
  private power = "brak";
  private profile = "brak";
  private scene = "brak";
  private error = "";
  private midi = "";
  private serial = "Serial zamknięty. Wirtualne urządzenie działa lokalnie.";
  midiOn = false;
  private listener: Listener = () => {};
  private writer: ((frame: Uint8Array) => void) | null = null;

  subscribe(listener: Listener): void {
    this.listener = listener;
    this.publish();
  }

  attachSerial(writer: ((frame: Uint8Array) => void) | null, status: string): void {
    this.writer = writer;
    this.serial = status;
    this.publish();
  }

  toggleMidi(): void {
    this.midiOn = !this.midiOn;
    this.midi = this.midiOn ? "Projekcja włączona. Ikona nie idzie przez MIDI." : "";
    this.publish();
  }

  pressKey(index: number): void {
    const down = create(CommanderMessageSchema, {
      body: { case: "keyEvent", value: { index, down: true } },
    });
    this.emit("urządzenie", down);
    if (this.midiOn) {
      const note = mapKey(index, true);
      this.midi = note
        ? `Note ${note.number}\nIkona nie idzie przez MIDI.`
        : "Ikona nie idzie przez MIDI.";
    }
    const face = create(CommanderMessageSchema, {
      body: {
        case: "keyFace",
        value: { index, state: KeyUiState.ACTIVE, iconId: 4, label: "Scena" },
      },
    });
    this.emit("host", face);
    this.faces[index] = "Scena";
    this.publish();
  }

  reportPower(state: PowerState): void {
    const message = create(CommanderMessageSchema, {
      body: {
        case: "powerVerdict",
        value: {
          state,
          port: state === PowerState.FULL || state === PowerState.PD_TOO_WEAK ? PortKind.PD : PortKind.DATA,
          contract: { millivolts: 5000, milliamps: 1500 },
          minSupplyWatts: state === PowerState.PD_TOO_WEAK ? 45 : 0,
        },
      },
    });
    this.emit("urządzenie", message);
    this.power = powerLabel[state] ?? "brak";
    this.publish();
  }

  storeProfile(): void {
    const message = create(CommanderMessageSchema, {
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
    });
    this.emit("host", message);
    this.profile = "Nagranie";
    this.publish();
  }

  sendWidgets(): void {
    const message = create(CommanderMessageSchema, {
      body: {
        case: "screenWidgets",
        value: {
          activeScene: "Wywiad",
          nextScene: "Plansza",
          transport: TransportState.LIVE,
          levels: [{ channel: 0, level: 96 }],
          director: DirectorMode.AUTO,
          profileName: "Studio",
          link: LinkMode.USB_SERIAL,
          batteryPresent: false,
        },
      },
    });
    this.emit("host", message);
    this.scene = "Wywiad";
    this.publish();
  }

  injectBadFrame(): void {
    const hello = create(CommanderMessageSchema, {
      body: {
        case: "hello",
        value: {
          role: Role.CORE,
          deviceId: new Uint8Array([1]),
          keyCount: 3,
          fwVersion: 1,
          linkMode: LinkMode.USB_SERIAL,
          protocolVersion: 1,
        },
      },
    });
    const frame = encodeEnvelope(0, this.seq++, toBinary(CommanderMessageSchema, hello));
    frame[6] ^= 0xff;
    const decoded = decodeEnvelope(frame);
    const truncated = decodeEnvelope(frame.slice(0, 4));
    const crc = !decoded.ok && decoded.error === "bad_crc";
    const short = !truncated.ok && truncated.error === "truncated";
    this.error = crc && short ? "Odrzucono: złe CRC i ucięta ramka." : "Ramka nie została odrzucona.";
    this.lines.push(`lokalnie ${this.error}`);
    this.lines = this.lines.slice(-12);
    this.publish();
  }

  acceptFrame(frame: Uint8Array): void {
    const decoded = decodeEnvelope(frame);
    if (!decoded.ok) {
      this.error =
        decoded.error === "bad_crc"
          ? "Odrzucono: złe CRC."
          : decoded.error === "truncated"
            ? "Odrzucono: ucięta ramka."
            : `Odrzucono: ${decoded.error}.`;
      this.lines.push(`serial ${this.error}`);
      this.lines = this.lines.slice(-12);
      this.publish();
      return;
    }
    if ((decoded.envelope.flags & 1) !== 0) {
      this.lines.push(`serial raw seq=${decoded.envelope.seq} ${decoded.envelope.body.length} B`);
      this.lines = this.lines.slice(-12);
      this.publish();
      return;
    }
    const message = fromBinary(CommanderMessageSchema, decoded.envelope.body);
    this.apply(message);
    this.lines.push(`serial ${message.body.case ?? "pusta"} seq=${decoded.envelope.seq}`);
    this.lines = this.lines.slice(-12);
    this.publish();
  }

  private apply(message: CommanderMessage): void {
    if (message.body.case === "keyFace") {
      const index = message.body.value.index;
      if (index >= 0 && index < this.faces.length) {
        this.faces[index] = message.body.value.label || "—";
      }
    } else if (message.body.case === "powerVerdict") {
      this.power = powerLabel[message.body.value.state] ?? "brak";
    } else if (message.body.case === "profileStore") {
      this.profile = message.body.value.profile?.name || "brak";
    } else if (message.body.case === "screenWidgets") {
      this.scene = message.body.value.activeScene || "brak";
    }
    if (this.midiOn && !projectsToMidi(message.body.case)) {
      this.midi = "Ikona nie idzie przez MIDI.";
    }
  }

  private emit(side: string, message: CommanderMessage): void {
    const body = toBinary(CommanderMessageSchema, message);
    const frame = encodeEnvelope(0, this.seq++, body);
    this.writer?.(frame);
    const hex = [...frame].map((byte) => byte.toString(16).padStart(2, "0")).join(" ");
    this.lines.push(`${side} ${message.body.case ?? "pusta"} seq=${this.seq - 1} ${hex}`);
    this.lines = this.lines.slice(-12);
    this.error = "";
  }

  private publish(): void {
    this.listener({
      log: this.lines.join("\n"),
      faces: [...this.faces],
      power: this.power,
      profile: this.profile,
      scene: this.scene,
      error: this.error,
      midi: this.midi,
      serial: this.serial,
      midiOn: this.midiOn,
    });
  }
}
