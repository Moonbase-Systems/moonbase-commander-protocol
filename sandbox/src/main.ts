import { create } from "@bufbuild/protobuf";
import {
  ActionKind,
  ControlKind,
  FileFormat,
  Gesture,
  isDeviceAction,
  Link,
  mapCoreKey,
  mapEncoderDeckKey,
  mapEncoder,
  mapFader,
  mapKey,
  MappingSchema,
  ModuleState,
  ModuleType,
  PowerState,
  RequestKind,
  type Module,
} from "@moonbase/commander-protocol";
import { VirtualCommander, VirtualWire, type Control } from "@moonbase/commander-protocol/virtual";
import { Host } from "./host";
import { openSerial, type SerialSession } from "./serial";

const POWER_TEXT: Record<number, string> = {
  [PowerState.FULL]: "Pełna moc",
  [PowerState.LIMITED]: "Moc z ograniczeniem",
  [PowerState.PD_REQUIRED]: "Wymagany zasilacz PD",
  [PowerState.PD_TOO_WEAK]: "Za słaby kontrakt PD",
};

const at = <T extends HTMLElement>(id: string) => document.querySelector<T>(`[data-testid=${id}]`)!;

const device = new VirtualCommander();
const host = new Host(draw);
let wire: VirtualWire | undefined;
let serial: SerialSession | undefined;
let detached: Module[] = [];
let serialText = "";
let midiText = "";

function button(text: string, id: string, onClick: () => void): HTMLButtonElement {
  const element = document.createElement("button");
  element.type = "button";
  element.textContent = text;
  element.dataset.testid = id;
  element.addEventListener("click", onClick);
  return element;
}

/** Number of the control in the whole row, as the MIDI projection counts it. */
function rowNumber(module: Module, count: "encoderCount" | "faderCount", index: number): number {
  const before = device.inventory.slice(0, device.inventory.indexOf(module));
  return before.reduce((sum, other) => sum + other[count], index);
}

function keyMidi(module: Module, index: number): string {
  const silent = device.profiles
    .get(host.profiles?.activeId ?? 0)
    ?.mappings.some(
      ({ control, action }) =>
        String(control?.moduleUid) === String(module.uid) &&
        control?.kind === ControlKind.KEY &&
        control.index === index &&
        isDeviceAction(action?.kind ?? ActionKind.UNSPECIFIED),
    );
  const map = {
    [ModuleType.DECK]: mapKey,
    [ModuleType.CORE]: mapCoreKey,
    [ModuleType.ENCODER_DECK]: mapEncoderDeckKey,
  }[module.type as number];
  return map === undefined || silent ? "Ten klawisz nie idzie przez MIDI." : `Note ${map(index, true)?.number}`;
}

function drawDevice(): void {
  const rows = device.inventory.map((module) => {
    const row = document.createElement("div");
    row.className = "row module";
    const name = ModuleType[module.type];
    const id = `${name}-${module.position}`;
    row.append(`${name} ${module.position || ""}`);
    const control = (kind: ControlKind, index: number): Control => ({ moduleUid: module.uid, kind, index });
    for (let index = 0; index < module.keyCount; index++) {
      row.append(
        button(`K${index + 1}`, `${id}-key-${index}`, () => {
          const key = control(ControlKind.KEY, index);
          device.pressKey(key);
          device.releaseKey(key);
          midiText = keyMidi(module, index);
          draw();
        }),
      );
    }
    for (let index = 0; index < module.encoderCount; index++) {
      row.append(
        button(`E${index + 1} +1`, `${id}-encoder-${index}`, () => {
          device.turn(control(ControlKind.ENCODER, index), 1);
          midiText = `CC ${mapEncoder(rowNumber(module, "encoderCount", index), 0)?.number}`;
          draw();
        }),
      );
    }
    for (let index = 0; index < module.faderCount; index++) {
      const slider = document.createElement("input");
      slider.type = "range";
      slider.max = "16383";
      slider.ariaLabel = `Fader ${id}`;
      slider.dataset.testid = `${id}-fader-${index}`;
      const fader = control(ControlKind.FADER, index);
      slider.value = String(device.fader(fader).position);
      slider.addEventListener("change", () => {
        device.moveFader(fader, Number(slider.value));
        device.releaseFader(fader);
        const event = mapFader(rowNumber(module, "faderCount", index), Number(slider.value));
        midiText = `CC ${event?.number} = ${event?.value}`;
        draw();
      });
      row.append(slider);
    }
    if (module.type !== ModuleType.CORE) {
      row.append(
        button("Wyjmij", `${id}-detach`, () => {
          const gone = device.inventory.filter((other) => other === module || String(other.bayUid) === String(module.uid));
          device.detach(module.uid);
          detached = [...detached, ...gone];
          drawDevice();
        }),
      );
    }
    return row;
  });
  const back = button("Włóż wyjęte", "attach-all", () => {
    const modules = detached;
    detached = [];
    modules.forEach((module) => device.attach(module));
    drawDevice();
  });
  back.disabled = detached.length === 0;
  at("device").replaceChildren(...rows, back);
}

function draw(): void {
  const status = host.versionFits ? `Połączono: ${host.name}` : "Inna wersja protokołu, potrzebna aktualizacja.";
  at("link-status").textContent = host.connected ? status : "Brak urządzenia.";
  at("inventory").replaceChildren(
    ...(host.inventory?.modules ?? []).map((module) => {
      const item = document.createElement("li");
      item.textContent = `${ModuleType[module.type]} ${module.position || ""} ${ModuleState[module.state]}`;
      return item;
    }),
  );
  const active = host.profiles?.profiles.find((profile) => profile.id === host.profiles?.activeId);
  at("profile-name").textContent = active ? `${active.name}, wersja ${active.revision}` : "brak";
  at("mappings").textContent = host.profile ? String(host.profile.mappings.length) : "nie odczytano";
  at("power-label").textContent = POWER_TEXT[host.power?.state ?? 0] ?? "brak";
  at("files").textContent = host.files ? `${host.files.total}, wolne ${host.files.freeBytes} B` : "nie odczytano";
  at("file-progress").textContent = host.progress;
  at("serial-status").textContent = serialText;
  at("midi-line").textContent = midiText;
  at("log").textContent = host.log.join("\n");
  at<HTMLButtonElement>("map-key").disabled = host.profile === undefined;
}

function disconnect(): void {
  wire?.unplug();
  wire = undefined;
  void serial?.close();
  serial = undefined;
  host.detach();
}

at("connect-virtual").addEventListener("click", () => {
  disconnect();
  serialText = "";
  wire = new VirtualWire(device, host.handlers);
  host.attach(wire.host);
});
at("disconnect").addEventListener("click", disconnect);
at("read-profile").addEventListener("click", () => void host.readProfile(host.profiles?.activeId ?? 0));
at("map-key").addEventListener("click", () => {
  const deck = host.inventory?.modules.find((module) => module.type === ModuleType.DECK);
  if (deck !== undefined) {
    void host.map(
      create(MappingSchema, {
        control: { moduleUid: deck.uid, kind: ControlKind.KEY, index: 0 },
        gesture: Gesture.PRESS,
        action: { kind: ActionKind.PREVIEW_TO_PROGRAM },
        label: "Na Program",
      }),
    );
  }
});
at<HTMLInputElement>("key-file").addEventListener("change", async (event) => {
  const file = (event.target as HTMLInputElement).files?.[0];
  if (file !== undefined) {
    const format = file.type === "image/gif" ? FileFormat.GIF : FileFormat.JPEG;
    await host.sendFile(file.name, format, new Uint8Array(await file.arrayBuffer()));
    host.ask(RequestKind.KEY_FILE_LIST);
  }
});
at("bad-frame").addEventListener("click", () => {
  wire?.fail("toHost", "damage");
  device.setPower(device.power.state);
});
for (const [id, state] of [
  ["power-full", PowerState.FULL],
  ["power-limited", PowerState.LIMITED],
  ["power-pd", PowerState.PD_REQUIRED],
  ["power-weak", PowerState.PD_TOO_WEAK],
] as const) {
  at(id).addEventListener("click", () => device.setPower(state));
}

const serialButton = at<HTMLButtonElement>("serial-connect");
if (navigator.serial === undefined) {
  serialButton.disabled = true;
  serialText = "Ta przeglądarka nie ma Web Serial. Zostaje urządzenie wirtualne.";
}
serialButton.addEventListener("click", async () => {
  disconnect();
  try {
    const link: Link = new Link({ ...host.handlers, side: "host", write: (frame) => serial?.write(frame) });
    serial = await openSerial((chunk) => link.receive(chunk), disconnect);
    host.attach(link);
    serialText = "Port otwarty.";
  } catch (reason) {
    serialText = reason instanceof Error ? reason.message : "Nie otwarto portu.";
  }
  draw();
});

drawDevice();
draw();
