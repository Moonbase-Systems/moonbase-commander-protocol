import { create, fromBinary, toBinary } from "@bufbuild/protobuf";
import {
  CommanderMessageSchema,
  ControlKind,
  DirectorMode,
  KeyUiState,
  LinkMode,
  OutputState,
  PROTOCOL_VERSION,
  PortKind,
  PowerState,
  Role,
  decodeEnvelope,
  encodeEnvelope,
  mapKey,
  projectsToMidi,
  type CommanderMessage,
  type Envelope,
} from "@moonbase/commander-protocol";

const deckUid = new Uint8Array([0, 0, 0, 0, 0, 0, 0, 1]);
const deckKey = (index: number) => ({ moduleUid: deckUid, kind: ControlKind.KEY, index });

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
      body: { case: "keyEvent", value: { control: deckKey(index), down: true } },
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
        case: "stateUpdate",
        value: {
          controls: [{ control: deckKey(index), value: { case: "key", value: { state: KeyUiState.ACTIVE } }, text: "Scena" }],
        },
      },
    });
    this.emit("host", face);
    this.faces[index] = "Scena";
    this.publish();
  }

  reportPower(state: PowerState): void {
    const message = create(CommanderMessageSchema, {
      body: {
        case: "powerStatus",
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
        case: "profileList",
        value: { profiles: [{ id: 2, name: "Nagranie", revision: 1 }], activeId: 2 },
      },
    });
    this.emit("urządzenie", message);
    this.profile = "Nagranie";
    this.publish();
  }

  sendWidgets(): void {
    const message = create(CommanderMessageSchema, {
      body: {
        case: "sessionState",
        value: {
          activeScene: "Wywiad",
          nextScene: "Plansza",
          stream: { state: OutputState.LIVE },
          director: { mode: DirectorMode.AUTO },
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
          deviceUid: deckUid,
          fwVersion: 1,
          linkMode: LinkMode.USB_SERIAL,
          protocolVersion: PROTOCOL_VERSION,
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

  acceptFrame(envelope: Envelope): void {
    if ((envelope.flags & 1) !== 0) {
      this.lines.push(`serial raw seq=${envelope.seq} ${envelope.body.length} B`);
      this.lines = this.lines.slice(-12);
      this.publish();
      return;
    }
    const message = fromBinary(CommanderMessageSchema, envelope.body);
    this.apply(message);
    this.lines.push(`serial ${message.body.case ?? "pusta"} seq=${envelope.seq}`);
    this.lines = this.lines.slice(-12);
    this.publish();
  }

  private apply(message: CommanderMessage): void {
    if (message.body.case === "stateUpdate") {
      for (const state of message.body.value.controls) {
        const index = state.control?.index ?? -1;
        if (state.control?.kind === ControlKind.KEY && index < this.faces.length) {
          this.faces[index] = state.text || "—";
        }
      }
    } else if (message.body.case === "powerStatus") {
      this.power = powerLabel[message.body.value.state] ?? "brak";
    } else if (message.body.case === "profileList") {
      const { activeId, profiles } = message.body.value;
      this.profile = profiles.find((profile) => profile.id === activeId)?.name || "brak";
    } else if (message.body.case === "sessionState") {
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
