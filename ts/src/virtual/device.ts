import { create, fromBinary, toBinary, type MessageInitShape } from "@bufbuild/protobuf";
import {
  ActionKind,
  BatteryState,
  ChargeSpeed,
  CommanderMessageSchema,
  ControlKind,
  DeckIdle,
  DeckStart,
  DemoContent,
  Edge,
  FADER_POSITION_MAX,
  Feature,
  FileFormat,
  Gesture,
  KeyCaptions,
  Language,
  LIMITS,
  Link,
  LinkMode,
  LinkRoute,
  ModuleFault,
  ModuleSchema,
  ModuleState,
  ModuleType,
  OutputState,
  LockCodeState,
  LockKind,
  PairingState,
  PortKind,
  PowerState,
  PowerStatusSchema,
  PROTOCOL_VERSION,
  ProfileSchema,
  RequestKind,
  ResultCode,
  RestartReason,
  Role,
  SettingsSchema,
  startCablePairing,
  StartSound,
  StartStyle,
  Theme,
  UpdateState,
  textBytes,
  type CommanderMessage,
  type ControlRef,
  type ControlState,
  type FactoryReset,
  type LockChange,
  type FirmwareOffer,
  type Level,
  type LongTermKey,
  type MessageBody,
  type Module,
  type PowerStatus,
  type Profile,
  type SessionState,
  type Settings,
  type TransferBegin,
  type Unlock,
} from "../index.js";
import { VirtualDemo } from "./demo.js";
import { fullKit, uidText, VIRTUAL_OLDEST } from "./kit.js";
import { factoryProfile, profileFits } from "./profile.js";
import { VirtualUnlock } from "./unlock.js";

/** Size of the `storage` partition of the deck. */
export const DECK_STORAGE_BYTES = 0x9e0000;

export type Control = { moduleUid: Uint8Array; kind: ControlKind; index: number };
export type StoredFile = { id: string; format: FileFormat; name: string; content: Uint8Array };
export type Still = { number: number; content: Uint8Array };

export type VirtualOptions = {
  modules?: Module[];
  storageBytes?: number;
  /** Time of one step of a firmware update. There are ten steps. */
  updateStepMs?: number;
  /** How long the show stays in one scene. */
  demoSceneMs?: number;
  /** What Hello says. Everything by default; an empty list is a device with an older program. */
  features?: Feature[];
};

type HostEnd = { receive: (chunk: Uint8Array) => void; close: () => void };

type Supply = { port: PortKind; contract: { millivolts: number; milliamps: number }; minSupplyWatts?: number };

const POWER: Record<number, Supply> = {
  [PowerState.FULL]: { port: PortKind.PD, contract: { millivolts: 12000, milliamps: 3000 } },
  [PowerState.LIMITED]: { port: PortKind.DATA, contract: { millivolts: 5000, milliamps: 3000 } },
  [PowerState.PD_REQUIRED]: { port: PortKind.DATA, contract: { millivolts: 5000, milliamps: 500 }, minSupplyWatts: 45 },
  [PowerState.PD_TOO_WEAK]: { port: PortKind.PD, contract: { millivolts: 9000, milliamps: 2000 }, minSupplyWatts: 45 },
};

export function controlKey(control: Control | ControlRef, page = 0): string {
  return `${uidText(control.moduleUid)}/${control.kind}/${control.index}/${page}`;
}

function sameUid(left: Uint8Array | undefined, right: Uint8Array | undefined): boolean {
  return left !== undefined && right !== undefined && uidText(left) === uidText(right);
}

function defaultSettings(): Settings {
  return create(SettingsSchema, {
    brightnessPercent: 70,
    brightnessAuto: true,
    sounds: false,
    language: Language.POLISH,
    deckFullCharge: false,
    deckSleepMinutes: 10,
    rawMeasurements: false,
    deviceName: "Commander",
    theme: Theme.DARK,
    deckIdle: DeckIdle.DARK,
    deckIdleMinutes: 2,
    deckShowsPercent: true,
    deckShowsTime: true,
    deckShowsSpeed: true,
    startStyle: StartStyle.DEFAULT,
    deckStart: DeckStart.AS_CORE,
    faderSweep: true,
    startSound: StartSound.SIGNAL,
    demoContent: DemoContent.SHOW,
    demoSound: true,
    hints: true,
    reduceMotion: false,
    keyCaptions: KeyCaptions.ALWAYS,
    brightnessSensitivity: 50,
  });
}

/** The choices on the screen */
const LOCK_MINUTES = [1, 5, 15, 60, 0];

const ALL_FEATURES = [
  Feature.RESET_DECKS,
  Feature.GO_BACK,
  Feature.TOUR_START,
  Feature.LOCK_CHANGE,
  Feature.DEMO_CONTROL,
  Feature.LOCK_CODE,
];

/** Messages that an older program does not know */
const NEEDS: Partial<Record<NonNullable<MessageBody["case"]>, Feature>> = {
  firmwareGoBack: Feature.GO_BACK,
  tourStart: Feature.TOUR_START,
  lockChange: Feature.LOCK_CHANGE,
  demoControl: Feature.DEMO_CONTROL,
};

/** After the right code, for the command to come again */
const CODE_MS = 60_000;

const CODE_STATES = {
  asked: [PairingState.CONFIRMING, LockCodeState.ASKED],
  right: [PairingState.OFFERED, LockCodeState.RIGHT],
  cancelled: [PairingState.REJECTED, LockCodeState.CANCELLED],
  expired: [PairingState.EXPIRED, LockCodeState.EXPIRED],
} as const;

type AsksFor = "pairingOffer" | "factoryReset" | "firmwareGoBack" | "pairingRemove";

/** What the shop mode refuses, and a locked device to a host that is not trusted. What the device shows and all reading go on. */
const CLOSED: ReadonlySet<MessageBody["case"]> = new Set([
  "settings",
  "faderCalibrate",
  "factoryReset",
  "profileActivate",
  "profileDelete",
  "keyFileDelete",
  "firmwareInstall",
  "firmwareOffer",
  "pairingOffer",
  "pairingRemove",
  "wifiJoin",
  "wifiForget",
  "routeSettings",
  "demoStart",
  "demoStop",
  "demoControl",
  "tourStart",
  "firmwareGoBack",
  "lockChange",
]);

/**
 * The whole set without hardware. It speaks the protocol as `core` on the cable and keeps profiles, settings
 * and key files as the device does. The public methods are the hands of the user and the faults of the hardware.
 */
export class VirtualCommander {
  readonly profiles = new Map<number, Profile>();
  readonly files = new Map<string, StoredFile>();
  readonly stills = new Map<string, Still>();
  /** What the host has reported, by controlKey(control, page). */
  readonly states = new Map<string, ControlState>();
  activeProfile = 1;
  page = 0;
  session?: SessionState;
  levels: Level[] = [];
  settings = defaultSettings();
  power: PowerStatus;
  wifi = { connected: false, ssid: "" };
  readonly pairings = new Map<string, { id: Uint8Array; name: string; lastSeenMs: bigint }>();
  /** Set after HelloAck: is there a host that accepted the version. */
  hostAccepted = false;
  /** What Hello says from the next connect() on. */
  features: Feature[];
  /**
   * How the decks in the bays answer a factory reset: so many are erased, all by default, after so long. Fewer than there are: FAILED.
   * `listens: false`: NOT_FOUND.
   */
  deckReset: { delayMs: number; erased?: number; listens: boolean } = { delayMs: 0, listens: true };
  /** The program in the other copy, for firmwareGoBack. 0: there is none. */
  previousFirmware = VIRTUAL_OLDEST;
  identified?: Uint8Array;
  readonly demo: VirtualDemo;
  readonly unlock: VirtualUnlock;
  /** The update that the host offers on the screen, until answerOffer(). */
  offer?: FirmwareOffer;
  /** The profile of a demo or tour project. It is active while it is here. */
  temporaryProfile?: Profile;
  /** A device with a lock asks for its code before some commands, see codeFor: until answerCode(), then the same command may come once. */
  code: "not" | "asks" | "may" = "not";
  codeFor?: AsksFor;

  private modules: Module[];
  private codeTimer?: ReturnType<typeof setTimeout>;
  /** The command that the code is for, as it was sent. */
  private codeBody?: Uint8Array;
  private readonly pairingKeys = new Map<string, LongTermKey>();
  private hostTheme = Theme.DARK;
  private link?: Link;
  private readonly listeners = new Set<() => void>();
  private readonly holds = new Map<string, ReturnType<typeof setTimeout>>();
  private readonly faders = new Map<string, { position: number; touch: boolean }>();
  private readonly images = new Map<string, Uint8Array>();
  private readonly imageFloors = new Map<string, number>();
  private readonly floors = new Map<ModuleType, number>();
  private resetting = false;
  private updates: { uid: Uint8Array; fwVersion: number }[] = [];
  /** Its keys, knobs and faders are silent while it is locked. */
  lock = { kind: LockKind.UNSPECIFIED, minutes: 0, locked: false };
  /** The pairing that the host has proved */
  private trustedAs?: string;
  /** Where the faders go back to that were moved while it is locked. */
  private readonly homes = new Map<string, number>();
  private readonly storageBytes: number;
  private readonly updateStepMs: number;
  private readonly startedAt = Date.now();

  constructor(options: VirtualOptions = {}) {
    this.modules = options.modules ?? fullKit();
    this.storageBytes = options.storageBytes ?? DECK_STORAGE_BYTES;
    this.updateStepMs = options.updateStepMs ?? 100;
    this.features = options.features ?? [...ALL_FEATURES];
    this.power = this.powerStatus(PowerState.FULL);
    this.profiles.set(1, factoryProfile(this.modules));
    this.unlock = new VirtualUnlock(
      () => this.core.uid,
      (id) => (this.pairings.has(id) ? this.pairingKeys.get(id) : undefined),
    );
    this.demo = new VirtualDemo({
      emit: (body) => this.emit(body),
      changed: () => this.changed(),
      modules: () => this.modules,
      onAir: () => this.onAir,
      hasHost: () => this.hostAccepted,
      projectClosed: () => this.dropTemporaryProfile(),
      sceneMs: options.demoSceneMs ?? 20_000,
    });
  }

  get inventory(): readonly Module[] {
    return this.modules;
  }

  get freeBytes(): number {
    return this.storageBytes - [...this.files.values()].reduce((sum, file) => sum + file.content.length, 0);
  }

  /** The theme on the screens now. With THEME_HOST it is the last one of Studio, also after the cable is out. */
  get theme(): Theme.DARK | Theme.LIGHT {
    const chosen = this.settings.theme === Theme.HOST ? this.hostTheme : this.settings.theme;
    return chosen === Theme.LIGHT ? Theme.LIGHT : Theme.DARK;
  }

  /** What the controls do now: the profile of a project comes before the active one. */
  get profile(): Profile | undefined {
    return this.temporaryProfile ?? this.profiles.get(this.activeProfile);
  }

  private oldestAllowed(type: ModuleType): number {
    return this.floors.get(type) ?? VIRTUAL_OLDEST;
  }

  private dropTemporaryProfile(): void {
    if (this.temporaryProfile !== undefined) {
      this.temporaryProfile = undefined;
      this.states.clear();
      this.setPage(0);
    }
  }

  get onAir(): boolean {
    const running = (state?: OutputState) =>
      state === OutputState.STARTING || state === OutputState.LIVE || state === OutputState.STOPPING;
    return running(this.session?.stream?.state) || running(this.session?.recording?.state);
  }

  /** Called after every change. Returns the function that ends it. */
  subscribe(listener: () => void): () => void {
    this.listeners.add(listener);
    return () => this.listeners.delete(listener);
  }

  /** Plugs a host in. A second host takes the place of the first one. */
  connect(write: (frame: Uint8Array) => void): HostEnd {
    this.link?.close();
    this.hostAccepted = false;
    const link: Link = new Link({
      side: "device",
      write,
      onMessage: (message, seq) => this.handle(link, message, seq),
      onTransferBegin: (begin) => this.acceptTransfer(begin),
      onTransfer: (begin, content) => this.store(begin, content),
    });
    this.link = link;
    // After this call returns, so that the host has its end of the wire.
    queueMicrotask(() =>
      link.send({
        case: "hello",
        value: {
          role: Role.CORE,
          deviceUid: this.core.uid,
          name: this.settings.deviceName,
          fwVersion: this.core.fwVersion,
          linkMode: LinkMode.USB_SERIAL,
          protocolVersion: PROTOCOL_VERSION,
          features: this.features,
        },
      }),
    );
    return {
      receive: (chunk) => link.receive(chunk),
      close: () => {
        link.close();
        if (this.link === link) {
          this.link = undefined;
          this.unlock.disconnected();
          this.trustedAs = undefined;
          this.endQuestion();
          this.hostAccepted = false;
          this.session = undefined;
          this.levels = [];
          this.offer = undefined;
          this.demo.hostGone();
          this.changed();
        }
      },
    };
  }

  // ---- the hands of the user ----

  pressKey(control: Control): void {
    this.present(control, ControlKind.KEY);
    const page = this.pageOf(control);
    this.emitControl({ case: "keyEvent", value: { control, down: true, page } });
    this.localAction(control, page, Gesture.PRESS);
    const hold = this.mapping(control, page, Gesture.HOLD);
    if (hold !== undefined) {
      const key = controlKey(control);
      clearTimeout(this.holds.get(key));
      this.holds.set(
        key,
        setTimeout(() => {
          this.emitControl({ case: "keyEvent", value: { control, down: true, held: true, page } });
          this.localAction(control, page, Gesture.HOLD);
        }, hold.holdMs),
      );
    }
    this.changed();
  }

  releaseKey(control: Control): void {
    this.present(control, ControlKind.KEY);
    clearTimeout(this.holds.get(controlKey(control)));
    this.emitControl({ case: "keyEvent", value: { control, down: false, page: this.pageOf(control) } });
  }

  turn(control: Control, delta: number, down = false): void {
    this.present(control, ControlKind.ENCODER);
    this.emitControl({ case: "encoderEvent", value: { control, delta, down } });
  }

  /** Moves the fader by hand. It stays under the hand until releaseFader(). */
  moveFader(control: Control, position: number): void {
    this.present(control, ControlKind.FADER);
    const kept = Math.min(FADER_POSITION_MAX, Math.max(0, Math.round(position)));
    if (this.lock.locked && !this.fader(control).touch) {
      this.homes.set(controlKey(control), this.fader(control).position);
    }
    this.faders.set(controlKey(control), { position: kept, touch: true });
    this.emitControl({ case: "faderEvent", value: { control, position: kept, touch: true } });
    this.changed();
  }

  releaseFader(control: Control): void {
    const position = this.homes.get(controlKey(control)) ?? this.fader(control).position;
    this.homes.delete(controlKey(control));
    this.faders.set(controlKey(control), { position, touch: false });
    this.emitControl({ case: "faderEvent", value: { control, position, touch: false } });
    this.changed();
  }

  fader(control: Control): { position: number; touch: boolean } {
    this.present(control, ControlKind.FADER);
    return this.faders.get(controlKey(control)) ?? { position: 0, touch: false };
  }

  /** The buttons under the offer of an update. */
  answerOffer(accepted: boolean): void {
    if (this.offer !== undefined) {
      this.emit({ case: "firmwareAnswer", value: { fwVersion: this.offer.fwVersion, accepted } });
      this.offer = undefined;
      this.changed();
    }
  }

  setPage(page: number): void {
    const pages = Math.max(1, this.profile?.keyPages ?? 1);
    this.page = ((page % pages) + pages) % pages;
    this.sendKeyPage();
    this.changed();
  }

  // ---- modules, power and faults ----

  attach(module: Module): void {
    if (this.modules.some((other) => sameUid(other.uid, module.uid))) {
      throw new Error("The module is already in the set.");
    }
    this.modules = [...this.modules, module];
    this.emit({ case: "moduleEvent", value: { module } });
    this.sendVersions();
    this.moduleListChanged(module);
  }

  /** Takes a module out, a bay together with what sits in it. */
  detach(uid: Uint8Array): Module {
    const module = this.module(uid);
    if (module === undefined || module.type === ModuleType.CORE) {
      throw new Error("There is no such module to take out.");
    }
    const gone = this.modules.filter((other) => other === module || sameUid(other.bayUid, uid));
    this.modules = this.modules.filter((other) => !gone.includes(other));
    for (const other of gone) {
      this.emit({ case: "moduleEvent", value: { module: { ...other, state: ModuleState.DETACHED } } });
      this.moduleListChanged(other);
    }
    this.sendVersions();
    return module;
  }

  fault(uid: Uint8Array, fault: ModuleFault): void {
    const state = fault === ModuleFault.UNSPECIFIED ? ModuleState.READY : ModuleState.FAULT;
    const module = this.changeModule(uid, { state });
    this.emit({ case: "moduleEvent", value: { module, fault } });
    this.changed();
  }

  /** Sets a lock on the device or removes it. It can lock itself at once. */
  setLock(kind: LockKind, minutes = 5, locked = false): void {
    this.lock = { kind, minutes: kind === LockKind.UNSPECIFIED ? 0 : minutes, locked: kind !== LockKind.UNSPECIFIED && locked };
    if (kind === LockKind.UNSPECIFIED || locked) {
      this.answerCode(kind === LockKind.UNSPECIFIED);
    }
    this.sendLock();
    this.changed();
  }

  /** What the owner does on the device when it asks for the code of its lock: the right code, or the way back. */
  answerCode(right: boolean): void {
    if (this.code !== "asks") {
      return;
    }
    if (right) {
      this.code = "may";
      this.codeTimer = setTimeout(() => this.expireCode(), CODE_MS);
      this.tellCode("right");
    } else {
      this.tellCode("cancelled");
      this.endQuestion();
    }
    this.changed();
  }

  /** The time after the right code is over. It comes by itself after 60 s. */
  expireCode(): void {
    if (this.code === "may") {
      this.tellCode("expired");
      this.endQuestion();
      this.changed();
    }
  }

  setPower(state: PowerState): void {
    this.power = this.powerStatus(state);
    this.emit({ case: "powerStatus", value: this.power });
    this.changed();
  }

  // ---- messages of the host ----

  private handle(link: Link, message: CommanderMessage, seq: number): void {
    const { body } = message;
    if (body.case === "helloAck") {
      this.hostAccepted = body.value.accepted;
      if (this.hostAccepted) {
        this.sendInventory();
        this.sendProfiles();
        this.emit({ case: "powerStatus", value: this.power });
        this.sendKeyPage();
        this.sendVersions();
        this.demo.report();
        this.sendLock();
      }
      this.changed();
      return;
    }
    const answer = (code: ResultCode, detail?: number) => link.result(seq, code, detail);
    if (!this.hostAccepted) {
      answer(ResultCode.BAD_VERSION);
      return;
    }
    if ((this.demo.shopMode || this.closedByLock) && CLOSED.has(body.case)) {
      answer(ResultCode.LOCKED);
      return;
    }
    const needed = body.case === undefined ? undefined : NEEDS[body.case];
    if (needed !== undefined && !this.features.includes(needed)) {
      answer(ResultCode.UNKNOWN_MESSAGE);
      return;
    }
    switch (body.case) {
      case "ping":
        return;
      case "stateUpdate":
        body.value.controls.forEach((state) => this.show(state));
        break;
      case "sessionState":
        this.session = body.value;
        this.hostTheme = body.value.hostTheme || this.hostTheme;
        this.demo.sessionChanged();
        break;
      case "levels":
        this.levels = body.value.levels;
        break;
      case "request":
        this.answer(body.value.kind, answer);
        break;
      case "identify":
        if (this.module(body.value.moduleUid) === undefined) {
          answer(ResultCode.NOT_FOUND);
          break;
        }
        this.identified = body.value.moduleUid;
        setTimeout(() => {
          this.identified = undefined;
          this.changed();
        }, body.value.durationMs);
        answer(ResultCode.OK);
        break;
      case "profileRead":
        this.sendProfile(body.value.id, answer);
        break;
      case "profileActivate":
        if (!this.profiles.has(body.value.id)) {
          answer(ResultCode.NOT_FOUND);
          break;
        }
        answer(ResultCode.OK);
        this.activate(body.value.id);
        break;
      case "profileDelete":
        if (body.value.id === this.activeProfile) {
          answer(ResultCode.NOT_ALLOWED);
          break;
        }
        answer(this.profiles.delete(body.value.id) ? ResultCode.OK : ResultCode.NOT_FOUND);
        this.sendProfiles();
        break;
      case "keyFileDelete":
        answer(this.files.delete(uidText(body.value.id)) ? ResultCode.OK : ResultCode.NOT_FOUND);
        break;
      case "settings":
        this.writeSettings(body.value, answer);
        break;
      case "faderCalibrate": {
        const module = this.module(body.value.control?.moduleUid);
        const hasPower = this.power.state === PowerState.FULL || this.power.state === PowerState.LIMITED;
        answer(
          (module?.faderCount ?? 0) <= (body.value.control?.index ?? 0)
            ? ResultCode.NOT_FOUND
            : (this.busy ?? (hasPower ? ResultCode.OK : ResultCode.NOT_ALLOWED)),
        );
        break;
      }
      case "factoryReset":
        if (!body.value.settings && !body.value.profiles && !body.value.pairings) {
          answer(ResultCode.BAD_VALUE);
          break;
        }
        if (this.busy !== undefined) {
          answer(this.busy);
          break;
        }
        if (body.value.decks && this.features.includes(Feature.RESET_DECKS)) {
          if (this.decksInBays === 0 || !this.deckReset.listens) {
            answer(ResultCode.NOT_FOUND);
          } else if (!this.asksForCode(body, answer)) {
            this.resetWithDecks(body.value, answer);
          }
          break;
        }
        if (this.asksForCode(body, answer)) {
          break;
        }
        answer(ResultCode.OK);
        this.reset(body.value);
        break;
      case "firmwareGoBack":
        this.goBack(body, answer);
        break;
      case "demoStart":
        answer(this.demo.start(body.value.content, body.value.sound, body.value.shopMode));
        break;
      case "demoStop":
        answer(this.demo.stop());
        break;
      case "demoControl":
        answer(this.demo.control(body.value));
        break;
      case "tourStart":
        answer(this.busy ?? this.demo.startTour(body.value.whole));
        break;
      case "lockChange":
        answer(this.changeLock(body.value));
        break;
      case "tourStop":
        this.demo.endTour();
        answer(ResultCode.OK);
        break;
      case "projectOffer":
        answer(body.value.open && (this.demo.shopMode || this.lock.locked) ? ResultCode.LOCKED : this.demo.offerProject(body.value));
        this.changed();
        break;
      case "projectStatus":
        this.demo.projectStatus(body.value);
        break;
      case "firmwareOffer":
        this.offer = body.value.fwVersion === 0 ? undefined : body.value;
        answer(ResultCode.OK);
        break;
      case "firmwareInstall":
        this.install(body.value.moduleUid, body.value.fwVersion, answer);
        break;
      case "wifiJoin":
        answer(ResultCode.OK);
        this.wifi = { connected: true, ssid: body.value.ssid };
        this.sendWifi();
        break;
      case "wifiForget":
        answer(this.wifi.ssid === body.value.ssid ? ResultCode.OK : ResultCode.NOT_FOUND);
        if (this.wifi.ssid === body.value.ssid) {
          this.wifi = { connected: false, ssid: "" };
          this.sendWifi();
        }
        break;
      case "routeSettings":
        answer(ResultCode.OK);
        break;
      case "unlock":
        void this.takeUnlock(body.value, answer);
        break;
      case "pairingOffer":
        this.offerPairing(body, answer);
        break;
      case "pairingRemove":
        if (this.pairings.has(uidText(body.value.id)) && this.asksForCode(body, answer)) {
          break;
        }
        answer(this.pairings.delete(uidText(body.value.id)) ? ResultCode.OK : ResultCode.NOT_FOUND);
        this.sendPairings();
        if (this.trustedAs === uidText(body.value.id)) {
          this.trustedAs = undefined;
          this.sendLock();
        }
        break;
      default:
        answer(ResultCode.NOT_ALLOWED);
        return;
    }
    this.changed();
  }

  private show(state: ControlState): void {
    if (state.control === undefined || this.module(state.control.moduleUid) === undefined) {
      return;
    }
    this.states.set(controlKey(state.control, state.page), state);
    if (state.value.case === "fader") {
      const key = controlKey(state.control);
      if (!this.faders.get(key)?.touch) {
        this.faders.set(key, { position: state.value.value.position, touch: false });
      }
    }
  }

  private answer(kind: RequestKind, answer: (code: ResultCode) => void): void {
    switch (kind) {
      case RequestKind.INVENTORY:
        return this.sendInventory();
      case RequestKind.VERSIONS:
        return this.sendVersions();
      case RequestKind.DEMO:
        return this.demo.report();
      case RequestKind.UNLOCK_CHALLENGE:
        if (!this.demo.shopMode && this.lock.kind === LockKind.UNSPECIFIED) {
          return answer(ResultCode.NOT_ALLOWED);
        }
        return this.emit({ case: "unlockChallenge", value: this.unlock.challenge() });
      case RequestKind.LOCK:
        return this.sendLock();
      case RequestKind.LOG:
        return this.emit({
          case: "deviceLog",
          value: { uptimeS: Math.floor((Date.now() - this.startedAt) / 1000), lastRestart: RestartReason.POWER },
        });
      case RequestKind.PROFILE_LIST:
        return this.sendProfiles();
      case RequestKind.SETTINGS:
        return this.emit({ case: "settings", value: this.settings });
      case RequestKind.KEY_FILE_LIST:
        return this.sendFiles();
      case RequestKind.WIFI_SCAN:
        return this.emit({
          case: "wifiScan",
          value: {
            networks: [
              { ssid: "Studio", rssiDbm: -48, secured: true, saved: this.wifi.ssid === "Studio" },
              { ssid: "Goście", rssiDbm: -71, secured: false },
            ],
          },
        });
      case RequestKind.WIFI_STATUS:
        return this.sendWifi();
      case RequestKind.PAIRING_LIST:
        return this.sendPairings();
      case RequestKind.POWER:
        this.emit({ case: "powerStatus", value: this.power });
        return this.sendBattery();
      case RequestKind.DIAGNOSTICS:
        return this.emit({
          case: "diagnostics",
          value: {
            uptimeS: Math.floor((Date.now() - this.startedAt) / 1000),
            freeHeap: 20 * 1024 * 1024,
            framesIn: this.link?.framesIn,
            framesOut: this.link?.framesOut,
            crcErrors: this.link?.stream.badCrc,
            modules: this.modules.slice(1).map((module) => ({ moduleUid: module.uid, frames: 1000 })),
          },
        });
      default:
        answer(ResultCode.BAD_VALUE);
    }
  }

  private writeSettings(change: Settings, answer: (code: ResultCode) => void): void {
    if ((change.brightnessPercent ?? 0) > 100 || (change.brightnessSensitivity ?? 0) > 100 || !(Theme[change.theme ?? Theme.DARK] && change.theme !== Theme.UNSPECIFIED) || textBytes(change.deviceName ?? "") > LIMITS.deviceName) {
      answer(ResultCode.BAD_VALUE);
      return;
    }
    const written = Object.entries(change).filter(([name, value]) => !name.startsWith("$") && value !== undefined);
    this.settings = create(SettingsSchema, { ...this.settings, ...Object.fromEntries(written) });
    answer(ResultCode.OK);
    this.emit({ case: "settings", value: this.settings });
  }

  private reset({ settings, profiles, pairings }: FactoryReset): void {
    if (settings) {
      this.settings = defaultSettings();
      this.wifi = { connected: false, ssid: "" };
    }
    if (pairings) {
      this.pairings.clear();
      this.demo.shopCodeSet = false;
    }
    if (profiles) {
      this.profiles.clear();
      this.profiles.set(1, factoryProfile(this.modules));
      this.files.clear();
      this.stills.clear();
      this.activate(1);
    }
  }

  /** The decks go first. What begins meanwhile keeps the core as it is. */
  private get decksInBays(): number {
    return this.modules.filter(({ type, bayUid }) => type === ModuleType.DECK && bayUid.length > 0).length;
  }

  private resetWithDecks(what: FactoryReset, answer: (code: ResultCode, detail?: number) => void): void {
    const decks = this.decksInBays;
    const { delayMs, erased = decks } = this.deckReset;
    this.resetting = true;
    const end = () => {
      this.resetting = false;
      const code = erased < decks ? ResultCode.FAILED : (this.busy ?? ResultCode.OK);
      answer(code, erased);
      if (code === ResultCode.OK) {
        this.reset(what);
      }
      this.changed();
    };
    if (delayMs === 0) {
      end();
    } else {
      setTimeout(end, delayMs);
    }
  }

  private goBack(body: Extract<CommanderMessage["body"], { case: "firmwareGoBack" }>, answer: (code: ResultCode) => void): void {
    const { core, previousFirmware } = this;
    const code =
      previousFirmware === 0
        ? ResultCode.NOT_FOUND
        : previousFirmware < this.oldestAllowed(ModuleType.CORE)
          ? ResultCode.TOO_OLD
          : (this.busy ?? ResultCode.OK);
    if (code === ResultCode.OK && this.asksForCode(body, answer)) {
      return;
    }
    answer(code);
    if (code === ResultCode.OK) {
      this.previousFirmware = core.fwVersion;
      this.changeModule(core.uid, { fwVersion: previousFirmware });
      this.sendInventory();
      this.sendVersions();
    }
  }

  private changeLock({ minutes, now }: LockChange): ResultCode {
    const { kind } = this.lock;
    if (kind === LockKind.UNSPECIFIED) {
      return ResultCode.NOT_FOUND;
    }
    if ((minutes === undefined && !now) || !LOCK_MINUTES.includes(minutes ?? 0)) {
      return ResultCode.BAD_VALUE;
    }
    if (minutes !== undefined && this.trustedAs === undefined) {
      return ResultCode.NOT_ALLOWED;
    }
    if (now && (this.onAir || this.demo.running)) {
      return this.onAir ? ResultCode.ON_AIR : ResultCode.BUSY;
    }
    if (now) {
      this.demo.endTour();
    }
    this.setLock(kind, minutes ?? this.lock.minutes, now || this.lock.locked);
    return ResultCode.OK;
  }

  /** Why the device takes no reset, calibration or older program now */
  private get busy(): ResultCode.ON_AIR | ResultCode.BUSY | undefined {
    if (this.onAir) {
      return ResultCode.ON_AIR;
    }
    return this.updates.length > 0 || this.resetting ? ResultCode.BUSY : undefined;
  }

  private get closedByLock(): boolean {
    return this.lock.locked && this.trustedAs === undefined;
  }

  private sendLock(): void {
    this.emit({ case: "lockState", value: { ...this.lock, trusted: this.trustedAs !== undefined } });
  }

  private async takeUnlock(unlock: Unlock, answer: (code: ResultCode, detail?: number) => void): Promise<void> {
    const { shopMode } = this.demo;
    if (shopMode ? unlock.keepLock : this.lock.kind === LockKind.UNSPECIFIED) {
      answer(ResultCode.NOT_ALLOWED);
      return;
    }
    const { code, detail } = await this.unlock.check(unlock);
    answer(code, detail);
    if (code !== ResultCode.OK) {
      return;
    }
    if (shopMode) {
      this.demo.stop();
    } else if (unlock.keepLock) {
      this.trustedAs = unlock.proof.case === "pairing" ? uidText(unlock.proof.value.pairingId) : undefined;
      this.sendLock();
      this.changed();
    } else {
      this.setLock(LockKind.UNSPECIFIED);
    }
  }

  private endQuestion(): void {
    this.code = "not";
    this.codeFor = undefined;
    this.codeBody = undefined;
    clearTimeout(this.codeTimer);
  }

  private tellCode(state: keyof typeof CODE_STATES): void {
    const [pairing, other] = CODE_STATES[state];
    const secondsLeft = state === "right" ? CODE_MS / 1000 : 0;
    this.emit(
      this.codeFor === "pairingOffer"
        ? { case: "pairingStatus", value: { state: pairing, secondsLeft } }
        : { case: "lockCodeStatus", value: { state: other, secondsLeft } },
    );
  }

  /** With a lock on the device these commands need its code first. True: the command has got its answer. */
  private asksForCode(body: Extract<CommanderMessage["body"], { case: AsksFor }>, answer: (code: ResultCode) => void): boolean {
    const pairs = body.case === "pairingOffer";
    if (this.lock.kind === LockKind.UNSPECIFIED || this.trustedAs !== undefined || (!pairs && !this.features.includes(Feature.LOCK_CODE))) {
      return false;
    }
    const bytes = toBinary(CommanderMessageSchema, create(CommanderMessageSchema, { body }));
    const same = this.codeFor === body.case && (pairs || uidText(this.codeBody ?? new Uint8Array()) === uidText(bytes));
    if (this.code === "may" && same) {
      this.endQuestion();
      return false;
    }
    if (this.onAir) {
      answer(ResultCode.ON_AIR);
      return true;
    }
    if (this.code === "asks" && !same) {
      answer(ResultCode.BUSY);
      return true;
    }
    this.endQuestion();
    this.code = "asks";
    this.codeFor = body.case;
    this.codeBody = bytes;
    answer(ResultCode.LOCKED);
    this.tellCode("asked");
    this.changed();
    return true;
  }

  private offerPairing(body: Extract<CommanderMessage["body"], { case: "pairingOffer" }>, answer: (code: ResultCode) => void): void {
    const { publicKey, name } = body.value;
    const mayFit = publicKey.length === 65 && publicKey[0] === 4 && name !== "" && this.pairings.size < 8;
    if (!mayFit || !this.asksForCode(body, answer)) {
      void this.pair(publicKey, name, answer);
    }
  }

  /** The keys are real, but nothing opens a session with them: the virtual device is always on its cable. */
  private async pair(publicKey: Uint8Array, name: string, answer: (code: ResultCode) => void): Promise<void> {
    if (this.pairings.size >= 8) {
      answer(ResultCode.NO_SPACE);
      return;
    }
    const pairing = await startCablePairing("device");
    let key: LongTermKey;
    try {
      key = await pairing.finish(publicKey);
    } catch {
      answer(ResultCode.BAD_VALUE);
      return;
    }
    answer(ResultCode.OK);
    const { id } = key;
    this.pairingKeys.set(uidText(id), key);
    this.pairings.set(uidText(id), { id, name, lastSeenMs: BigInt(Date.now()) });
    this.emit({ case: "pairingOffer", value: { publicKey: pairing.publicKey, name: this.settings.deviceName } });
    this.emit({ case: "pairingStatus", value: { state: PairingState.PAIRED } });
    this.sendPairings();
    this.changed();
  }

  // ---- content ----

  private acceptTransfer(begin: TransferBegin): ResultCode {
    if (!this.hostAccepted) {
      return ResultCode.BAD_VERSION;
    }
    const { content, totalLength } = begin;
    const always = content.case === "still" || (content.case === "profile" && content.value.temporary);
    if ((this.demo.shopMode || this.closedByLock) && !always) {
      return ResultCode.LOCKED;
    }
    switch (content.case) {
      case "keyFile":
        if (this.deck === undefined) {
          return ResultCode.NOT_FOUND;
        }
        if (content.value.format === FileFormat.UNSPECIFIED || content.value.id.length !== 8) {
          return ResultCode.BAD_VALUE;
        }
        if (totalLength > LIMITS.keyFileBytes || content.value.length !== totalLength) {
          return ResultCode.BAD_LENGTH;
        }
        return this.files.has(uidText(content.value.id)) || totalLength <= this.freeBytes ? ResultCode.OK : ResultCode.NO_SPACE;
      case "profile": {
        const { id, baseRevision, temporary } = content.value;
        if (temporary) {
          return this.demo.projectOpen ? ResultCode.OK : ResultCode.NOT_ALLOWED;
        }
        if (id === 0) {
          return ResultCode.BAD_VALUE;
        }
        if ((this.profiles.get(id)?.revision ?? 0) !== baseRevision) {
          return ResultCode.CONFLICT;
        }
        return this.profiles.has(id) || this.profiles.size < LIMITS.profiles ? ResultCode.OK : ResultCode.NO_SPACE;
      }
      case "still":
        return this.deck === undefined ? ResultCode.NOT_FOUND : ResultCode.OK;
      case "firmware":
        if (this.onAir) {
          return ResultCode.ON_AIR;
        }
        if (content.value.fwVersion < this.oldestAllowed(content.value.moduleType)) {
          return ResultCode.TOO_OLD;
        }
        return this.updates.length === 0 ? ResultCode.OK : ResultCode.BUSY;
      case "notes":
        return ResultCode.OK;
      default:
        return ResultCode.BAD_VALUE;
    }
  }

  private async store(begin: TransferBegin, content: Uint8Array): Promise<ResultCode> {
    const code = await this.write(begin, content);
    if (code === ResultCode.OK) {
      this.changed();
    }
    return code;
  }

  private async write({ content: about }: TransferBegin, content: Uint8Array): Promise<ResultCode> {
    switch (about.case) {
      case "keyFile": {
        const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", content.slice().buffer));
        const id = uidText(about.value.id);
        if (uidText(digest.subarray(0, 8)) !== id) {
          return ResultCode.BAD_VALUE;
        }
        this.files.set(id, { id, format: about.value.format, name: about.value.name, content });
        return ResultCode.OK;
      }
      case "profile": {
        const { id, baseRevision, temporary } = about.value;
        let profile: Profile;
        try {
          profile = fromBinary(ProfileSchema, content);
        } catch {
          return ResultCode.UNKNOWN_MESSAGE;
        }
        if (!profileFits(profile)) {
          return ResultCode.BAD_LENGTH;
        }
        if (temporary) {
          this.temporaryProfile = { ...profile, id: 0, revision: 0 };
          this.states.clear();
          this.setPage(0);
          return ResultCode.OK;
        }
        // Written since the transfer began, for example on the screen of the device.
        if ((this.profiles.get(id)?.revision ?? 0) !== baseRevision) {
          return ResultCode.CONFLICT;
        }
        this.profiles.set(id, { ...profile, id, revision: baseRevision + 1 });
        this.sendProfiles();
        if (id === this.activeProfile) {
          this.setPage(this.page);
        }
        return ResultCode.OK;
      }
      case "still": {
        const { sourceId, number } = about.value;
        if (number > (this.stills.get(sourceId)?.number ?? -1)) {
          this.stills.set(sourceId, { number, content });
        }
        return ResultCode.OK;
      }
      case "firmware":
        this.images.set(`${about.value.moduleType}/${about.value.fwVersion}`, content);
        this.imageFloors.set(`${about.value.moduleType}/${about.value.fwVersion}`, about.value.oldestAllowed);
        return ResultCode.OK;
      case "notes":
        return ResultCode.OK;
      default:
        return ResultCode.BAD_VALUE;
    }
  }

  private install(uid: Uint8Array, fwVersion: number, answer: (code: ResultCode) => void): void {
    const module = this.module(uid);
    if (this.onAir) {
      return answer(ResultCode.ON_AIR);
    }
    if (module === undefined || !this.images.has(`${module.type}/${fwVersion}`)) {
      return answer(ResultCode.NOT_FOUND);
    }
    if (this.updates.some((update) => uidText(update.uid) === uidText(uid))) {
      return answer(ResultCode.BUSY);
    }
    answer(ResultCode.OK);
    this.updates.push({ uid, fwVersion });
    this.reportUpdate(uid, fwVersion, UpdateState.WAITING, 0);
    if (this.updates.length === 1) {
      // The others of the same set come right behind.
      setTimeout(() => this.nextUpdate(), this.updateStepMs);
    }
  }

  private reportUpdate(moduleUid: Uint8Array, fwVersion: number, state: UpdateState, percent: number): void {
    this.emit({ case: "firmwareStatus", value: { moduleUid, state, percent, fwVersion } });
  }

  /** One module after another. The core goes last, because its restart ends the link. */
  private nextUpdate(): void {
    const update =
      this.updates.find(({ uid }) => this.module(uid)?.type !== ModuleType.CORE) ?? this.updates[0];
    if (update === undefined) {
      this.images.clear();
      return;
    }
    if (this.onAir) {
      setTimeout(() => this.nextUpdate(), this.updateStepMs);
      return;
    }
    const { uid, fwVersion } = update;
    const end = (state: UpdateState, percent: number) => {
      this.reportUpdate(uid, fwVersion, state, percent);
      this.updates = this.updates.filter((other) => other !== update);
      this.nextUpdate();
    };
    const step = (percent: number) => {
      if (this.module(uid) === undefined) {
        return end(UpdateState.FAILED, percent);
      }
      if (percent < 100) {
        this.reportUpdate(uid, fwVersion, UpdateState.WRITING, percent);
        setTimeout(() => step(percent + 10), this.updateStepMs);
        return;
      }
      this.reportUpdate(uid, fwVersion, UpdateState.RESTARTING, 100);
      const updated = this.changeModule(uid, { state: ModuleState.READY, fwVersion });
      const floor = this.imageFloors.get(`${updated.type}/${fwVersion}`) ?? 0;
      this.floors.set(updated.type, Math.max(floor, this.oldestAllowed(updated.type)));
      this.emit({ case: "moduleEvent", value: { module: updated } });
      this.sendVersions();
      this.changed();
      end(UpdateState.DONE, 100);
    };
    if (this.module(uid) !== undefined) {
      this.changeModule(uid, { state: ModuleState.UPDATING });
    }
    step(0);
  }

  // ---- actions that the device does itself ----

  private localAction(control: Control, page: number, gesture: Gesture): void {
    if (this.lock.locked) {
      return;
    }
    const action = this.mapping(control, page, gesture)?.action;
    switch (action?.kind) {
      case ActionKind.PROFILE:
        if (this.profiles.has(action.number)) {
          this.activate(action.number);
        }
        return;
      case ActionKind.PROFILE_NEXT: {
        const ids = [...this.profiles.keys()].sort((left, right) => left - right);
        this.activate(ids[ids.indexOf(this.activeProfile) + 1] ?? ids[0] ?? this.activeProfile);
        return;
      }
      case ActionKind.KEY_PAGE:
        this.setPage(action.number);
        return;
      case ActionKind.KEY_PAGE_NEXT:
        this.setPage(this.page + 1);
        return;
      case ActionKind.BRIGHTNESS:
        this.writeSettings(
          create(SettingsSchema, this.settings.brightnessAuto ? { brightnessSensitivity: action.number } : { brightnessPercent: action.number }),
          () => undefined,
        );
        return;
      case ActionKind.BRIGHTNESS_AUTO_TOGGLE:
        this.writeSettings(create(SettingsSchema, { brightnessAuto: !this.settings.brightnessAuto }), () => undefined);
        return;
    }
  }

  private mapping(control: Control, page: number, gesture: Gesture) {
    return this.profile?.mappings.find(
        (mapping) =>
          mapping.control !== undefined &&
          controlKey(mapping.control, mapping.page) === controlKey(control, page) &&
          mapping.gesture === gesture,
      );
  }

  private activate(id: number): void {
    this.demo.endOffer();
    this.activeProfile = id;
    this.states.clear();
    this.sendProfiles();
    this.setPage(0);
  }

  // ---- messages of the device ----

  private sendVersions(): void {
    this.emit({
      case: "versions",
      value: {
        modules: this.modules.map(({ uid, type, fwVersion }) => ({
          moduleUid: uid,
          fwVersion,
          buildCommit: 0xa3f91c2b,
          buildTime: 1798070400,
          oldestAllowed: this.oldestAllowed(type),
          neededFwVersion: type === ModuleType.CORE ? 0 : this.core.fwVersion,
          ...(type === ModuleType.CORE && { previousFwVersion: this.previousFirmware, radioFwVersion: 0x020301 }),
          ...((type === ModuleType.STRIP_MASTER || type === ModuleType.STRIP_CHANNEL) && {
            faderFwVersion: 0x020100,
            faderProtocol: 0x0600,
          }),
        })),
      },
    });
  }

  /** In a demo the hands of the visitor stay in the device, except when Studio has opened a project for it. */
  private emitControl(body: MessageBody): void {
    this.demo.touched();
    if (!this.demo.keepsControls && !this.lock.locked) {
      this.emit(body);
    }
  }

  private emit(body: MessageBody): void {
    if (this.hostAccepted) {
      this.link?.send(body);
    }
  }

  private sendInventory(): void {
    this.emit({ case: "inventory", value: { modules: this.modules } });
  }

  private sendProfiles(): void {
    this.emit({
      case: "profileList",
      value: {
        profiles: [...this.profiles.values()].map(({ id, name, revision, color }) => ({ id, name, revision, color })),
        activeId: this.activeProfile,
      },
    });
  }

  private sendProfile(id: number, answer: (code: ResultCode) => void): void {
    const profile = this.profiles.get(id);
    if (profile === undefined || this.link === undefined) {
      answer(ResultCode.NOT_FOUND);
      return;
    }
    answer(ResultCode.OK);
    this.link
      .transfer({ case: "profile", value: { id, baseRevision: profile.revision } }, toBinary(ProfileSchema, profile))
      .done.catch(() => {}); // the host is gone and will ask again
  }

  private sendFiles(): void {
    const files = [...this.files.values()].map(({ id, format, name, content }) => ({
      id: Uint8Array.from(id.match(/../g) ?? [], (byte) => parseInt(byte, 16)),
      format,
      name,
      length: content.length,
    }));
    for (let offset = 0; offset === 0 || offset < files.length; offset += LIMITS.keyFilesPerMessage) {
      this.emit({
        case: "keyFileList",
        value: {
          files: files.slice(offset, offset + LIMITS.keyFilesPerMessage),
          freeBytes: this.freeBytes,
          offset,
          total: files.length,
        },
      });
    }
  }

  private sendKeyPage(): void {
    if (this.deck !== undefined) {
      this.emit({ case: "keyPage", value: { moduleUid: this.deck.uid, page: this.page, visible: true } });
    }
  }

  private sendBattery(): void {
    if (this.deck !== undefined) {
      this.emit({
        case: "batteryStatus",
        value: {
          moduleUid: this.deck.uid,
          percent: 64,
          state: BatteryState.CHARGING,
          etaMinutes: 52,
          chargeSpeed: this.power.state === PowerState.FULL ? ChargeSpeed.FAST : ChargeSpeed.SLOW,
        },
      });
    }
  }

  private sendWifi(): void {
    const { connected, ssid } = this.wifi;
    this.emit({
      case: "wifiStatus",
      value: { connected, ssid, rssiDbm: connected ? -48 : 0, address: connected ? "192.0.2.10" : "", route: LinkRoute.CABLE },
    });
  }

  private sendPairings(): void {
    this.emit({ case: "pairingList", value: { pairings: [...this.pairings.values()] } });
  }

  // ---- the set ----

  private get core(): Module {
    const core = this.modules.find((module) => module.type === ModuleType.CORE);
    if (core === undefined) {
      throw new Error("A set has a core.");
    }
    return core;
  }

  private get deck(): Module | undefined {
    return this.modules.find((module) => module.type === ModuleType.DECK);
  }

  private module(uid: Uint8Array | undefined): Module | undefined {
    return this.modules.find((module) => sameUid(module.uid, uid));
  }

  private present(control: Control, kind: ControlKind): void {
    const module = this.module(control.moduleUid);
    const count = { [ControlKind.KEY]: module?.keyCount, [ControlKind.ENCODER]: module?.encoderCount, [ControlKind.FADER]: module?.faderCount }[
      kind as number
    ];
    if (control.kind !== kind || control.index < 0 || control.index >= (count ?? 0)) {
      throw new Error("There is no such control in the set.");
    }
  }

  private pageOf(control: Control): number {
    return sameUid(control.moduleUid, this.deck?.uid) ? this.page : 0;
  }

  private changeModule(uid: Uint8Array, change: MessageInitShape<typeof ModuleSchema>): Module {
    const module = this.module(uid);
    if (module === undefined) {
      throw new Error("There is no such module in the set.");
    }
    const changed = create(ModuleSchema, { ...module, ...change });
    this.modules = this.modules.map((other) => (other === module ? changed : other));
    return changed;
  }

  private moduleListChanged(module: Module): void {
    if (module.type === ModuleType.DECK) {
      this.sendKeyPage();
    }
    this.power = this.powerStatus(this.power.state);
    this.emit({ case: "powerStatus", value: this.power });
    this.changed();
  }

  private powerStatus(state: PowerState): PowerStatus {
    const load = (edge: Edge) => Math.min(100, this.modules.filter((module) => module.edge === edge).length * 18);
    const enabled = state === PowerState.FULL || state === PowerState.LIMITED;
    return create(PowerStatusSchema, {
      ...POWER[state],
      state,
      edges: [Edge.LEFT, Edge.RIGHT].map((edge) => ({ edge, enabled, budgetPercent: enabled ? load(edge) : 0 })),
    });
  }

  private changed(): void {
    this.listeners.forEach((listener) => listener());
  }
}
