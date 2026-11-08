import { PowerState } from "@moonbase/commander-protocol";
import { Bench } from "./bench";
import { openSerial } from "./serial";

const bench = new Bench();

const log = document.querySelector<HTMLElement>("[data-testid=log]")!;
const power = document.querySelector<HTMLElement>("[data-testid=power-label]")!;
const profile = document.querySelector<HTMLElement>("[data-testid=profile-name]")!;
const scene = document.querySelector<HTMLElement>("[data-testid=scene-name]")!;
const error = document.querySelector<HTMLElement>("[data-testid=error-label]")!;
const midiLine = document.querySelector<HTMLElement>("[data-testid=midi-line]")!;
const serialStatus = document.querySelector<HTMLElement>("[data-testid=serial-status]")!;
const midiButton = document.querySelector<HTMLButtonElement>("[data-testid=midi-toggle]")!;
const faces = [0, 1, 2].map((index) => document.querySelector<HTMLElement>(`[data-testid=key-face-${index}]`)!);

bench.subscribe((view) => {
  log.textContent = view.log;
  power.textContent = view.power;
  profile.textContent = view.profile;
  scene.textContent = view.scene;
  error.textContent = view.error;
  midiLine.textContent = view.midi;
  serialStatus.textContent = view.serial;
  midiButton.setAttribute("aria-pressed", view.midiOn ? "true" : "false");
  view.faces.forEach((label, index) => {
    faces[index].textContent = label;
  });
});

document.querySelectorAll<HTMLButtonElement>("[data-key]").forEach((button) => {
  button.addEventListener("click", () => {
    bench.pressKey(Number(button.dataset.key));
  });
});

const powers: Array<[string, PowerState]> = [
  ["power-full", PowerState.FULL],
  ["power-limited", PowerState.LIMITED],
  ["power-pd", PowerState.PD_REQUIRED],
  ["power-weak", PowerState.PD_TOO_WEAK],
];
for (const [id, state] of powers) {
  document.querySelector(`[data-testid=${id}]`)!.addEventListener("click", () => bench.reportPower(state));
}

document.querySelector("[data-testid=scenario-profile]")!.addEventListener("click", () => bench.storeProfile());
document.querySelector("[data-testid=scenario-widgets]")!.addEventListener("click", () => bench.sendWidgets());
document.querySelector("[data-testid=bad-frame]")!.addEventListener("click", () => bench.injectBadFrame());
midiButton.addEventListener("click", () => bench.toggleMidi());

const serialButton = document.querySelector<HTMLButtonElement>("[data-testid=serial-connect]")!;
if (navigator.serial === undefined) {
  serialButton.disabled = true;
  serialStatus.textContent = "Ta przeglądarka nie ma Web Serial. Zostaje urządzenie wirtualne.";
}

serialButton.addEventListener("click", () => {
  void openSerial((frame) => bench.acceptFrame(frame))
    .then((session) => {
      bench.attachSerial((frame) => session.write(frame), "Serial otwarty.");
    })
    .catch((reason: unknown) => {
      const message = reason instanceof Error ? reason.message : "Nie otwarto portu.";
      bench.attachSerial(null, message);
    });
});
