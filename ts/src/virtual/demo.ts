import {
  ControlKind,
  DemoContent,
  DemoFaders,
  DemoScene,
  FADER_POSITION_MAX,
  ModuleType,
  ProjectKind,
  ProjectPhase,
  ResultCode,
  TourTopic,
  type DemoControl,
  type MessageBody,
  type Module,
  type ProjectOffer,
  type ProjectStatus,
} from "../index.js";

type Device = {
  emit: (body: MessageBody) => void;
  changed: () => void;
  modules: () => readonly Module[];
  onAir: () => boolean;
  hasHost: () => boolean;
  /** The project of the host is gone, and with it the profile that came for it. */
  projectClosed: () => void;
  sceneMs: number;
};

const SCENES = [DemoScene.BREATH, DemoScene.WAVE, DemoScene.MIRROR, DemoScene.CHASE, DemoScene.MIX];
/** So often the host hears what the controls show. */
const FRAME_MS = 100;
const GUIDE_STEPS = 9;
const LIVE: ReadonlySet<TourTopic> = new Set([TourTopic.LIVE_SCENE, TourTopic.LIVE_MIX, TourTopic.LIVE_OUTPUT]);

/** Demo, shop mode and tour of the virtual device. The movements are simpler than the ones of the firmware. */
export class VirtualDemo {
  content = DemoContent.UNSPECIFIED;
  scene = DemoScene.UNSPECIFIED;
  step = 0;
  /** Of the playground */
  faders = DemoFaders.UNSPECIFIED;
  sound = false;
  shopMode = false;
  /** Set on the screen of the device only. */
  shopCodeSet = false;
  tour = { topic: TourTopic.UNSPECIFIED, step: 0, steps: 0 };
  /** What the host has opened for this device. */
  project = ProjectKind.UNSPECIFIED;
  /** The host leads the tutorial, not the device. */
  offered = false;

  /** What the shop mode goes on with when the stream or the recording ends. */
  private paused = DemoContent.UNSPECIFIED;
  private frames?: ReturnType<typeof setInterval>;
  private sceneStart = 0;

  constructor(private readonly device: Device) {}

  get running(): boolean {
    return this.content !== DemoContent.UNSPECIFIED;
  }

  get projectOpen(): boolean {
    return this.project !== ProjectKind.UNSPECIFIED;
  }

  /** Does the device keep the events of its controls for itself? */
  get keepsControls(): boolean {
    return this.running && this.content !== DemoContent.SESSION;
  }

  /** From the host or from the screen. In the shop mode the host is refused before; the screen asks for the exit code. */
  start(content: DemoContent, sound: boolean, shopMode = false): ResultCode {
    if (content === DemoContent.UNSPECIFIED || DemoContent[content] === undefined) {
      return ResultCode.BAD_VALUE;
    }
    if (this.device.onAir()) {
      return ResultCode.ON_AIR;
    }
    const needsModules = content === DemoContent.SHOW || content === DemoContent.PLAYGROUND;
    if (needsModules && this.device.modules().length < 2) {
      return ResultCode.NOT_FOUND;
    }
    if ((shopMode && !this.shopCodeSet) || (content === DemoContent.SESSION && !this.device.hasHost())) {
      return ResultCode.NOT_ALLOWED;
    }
    this.finish();
    this.endTour();
    this.sound = sound;
    this.shopMode = shopMode;
    this.play(content);
    if (content === DemoContent.SESSION) {
      this.askProject(ProjectKind.DEMO);
    }
    return ResultCode.OK;
  }

  stop(): ResultCode {
    if (!this.running && !this.shopMode) {
      return ResultCode.NOT_FOUND;
    }
    this.shopMode = false;
    this.finish();
    this.report();
    this.device.changed();
    return ResultCode.OK;
  }

  /** The visitor has done what the guide asks for. */
  nextStep(): void {
    if (this.content === DemoContent.GUIDE) {
      this.step = this.step === GUIDE_STEPS ? 1 : this.step + 1;
      this.report();
      this.device.changed();
    }
  }

  /** From the host. The screen of the device has the same. */
  control({ control }: DemoControl): ResultCode {
    const content = {
      scene: DemoContent.SHOW,
      play: DemoContent.SHOW,
      faders: DemoContent.PLAYGROUND,
      next: DemoContent.GUIDE,
    };
    if (control.case === undefined) {
      return ResultCode.BAD_VALUE;
    }
    if (this.content !== content[control.case]) {
      return ResultCode.NOT_ALLOWED;
    }
    switch (control.case) {
      case "scene":
        if (!SCENES.includes(control.value)) {
          return ResultCode.BAD_VALUE;
        }
        this.scene = control.value;
        this.sceneStart = Date.now();
        this.report();
        break;
      case "faders":
        if (control.value === DemoFaders.UNSPECIFIED || DemoFaders[control.value] === undefined) {
          return ResultCode.BAD_VALUE;
        }
        this.faders = control.value;
        this.report();
        break;
      case "next":
        this.nextStep();
        break;
      case "play":
        this.touched();
        break;
    }
    return ResultCode.OK;
  }

  /** A hand on any control ends the show and begins the playground. */
  touched(): void {
    if (this.content === DemoContent.SHOW) {
      this.play(DemoContent.PLAYGROUND);
    }
  }

  /** What the tour of the device shows now. Its steps for Studio need a project. */
  showTour(topic: TourTopic, step: number, steps: number): void {
    this.endOffer();
    this.tour = { topic, step, steps };
    this.reportTour();
    if (LIVE.has(topic) && !this.projectOpen) {
      this.askProject(ProjectKind.TOUR);
    }
    this.device.changed();
  }

  /** From the host: everything, or only the chapters of the modules. */
  startTour(whole: boolean): ResultCode {
    if (this.device.onAir()) {
      return ResultCode.ON_AIR;
    }
    if (this.running || this.shopMode) {
      return ResultCode.BUSY;
    }
    const has = (...types: ModuleType[]) => this.device.modules().some(({ type }) => types.includes(type));
    const chapters = [
      ...(has(ModuleType.STRIP_MASTER, ModuleType.STRIP_CHANNEL) ? [TourTopic.FADER, TourTopic.KNOB] : []),
      ...(has(ModuleType.DECK) ? [TourTopic.DECK] : []),
      ...(has(ModuleType.ENCODER_DECK) ? [TourTopic.ENCODER_DECK] : []),
    ];
    const topics = whole
      ? [TourTopic.WELCOME, TourTopic.TABS, TourTopic.STATUS_BAR, TourTopic.CORE_KEYS, ...chapters, TourTopic.LINK, TourTopic.END]
      : chapters;
    const [first] = topics;
    if (first === undefined) {
      return ResultCode.NOT_FOUND;
    }
    this.showTour(first, 1, topics.length);
    return ResultCode.OK;
  }

  endTour(): void {
    if (this.tour.topic !== TourTopic.UNSPECIFIED) {
      this.tour = { topic: TourTopic.UNSPECIFIED, step: 0, steps: 0 };
      this.reportTour();
      this.closeProject();
      this.device.changed();
    }
  }

  /** The host lends a profile for a tutorial of its own, or takes it back. */
  offerProject({ kind, open }: ProjectOffer): ResultCode {
    if (kind !== ProjectKind.TOUR) {
      return ResultCode.BAD_VALUE;
    }
    if (!open) {
      if (this.offered) {
        this.dropProject();
      }
      return ResultCode.OK;
    }
    if (this.device.onAir()) {
      return ResultCode.ON_AIR;
    }
    if (this.running || (this.projectOpen && !this.offered) || this.tour.topic !== TourTopic.UNSPECIFIED) {
      return ResultCode.BUSY;
    }
    this.project = kind;
    this.offered = true;
    return ResultCode.OK;
  }

  /** Something on the device ends what the host leads. */
  endOffer(): void {
    if (this.offered) {
      this.closeProject();
    }
  }

  projectStatus({ kind, phase }: ProjectStatus): void {
    if (this.offered || kind !== this.project || phase !== ProjectPhase.REFUSED) {
      return;
    }
    this.project = ProjectKind.UNSPECIFIED;
    if (kind === ProjectKind.DEMO) {
      this.leaveSession();
    } else {
      this.endTour();
    }
  }

  sessionChanged(): void {
    if (!this.device.onAir()) {
      if (this.paused !== DemoContent.UNSPECIFIED) {
        this.play(this.paused);
      }
      return;
    }
    if (this.running) {
      // The lock of the shop mode stays: a host could open it with a stream that isn't there.
      const content = this.content === DemoContent.SESSION ? DemoContent.SHOW : this.content;
      this.finish();
      this.paused = this.shopMode ? content : DemoContent.UNSPECIFIED;
      this.report();
      this.device.changed();
    }
    this.endTour();
    this.endOffer();
  }

  hostGone(): void {
    this.dropProject();
    if (this.content === DemoContent.SESSION) {
      this.leaveSession();
    }
  }

  report(): void {
    const { content, scene, step, sound, shopMode, shopCodeSet, faders } = this;
    this.device.emit({ case: "demoState", value: { content, scene, step, sound, shopMode, shopCodeSet, faders } });
    this.reportTour();
  }

  /** Without its project the session cannot go on. The shop mode shows something else then. */
  private leaveSession(): void {
    if (this.shopMode) {
      this.play(DemoContent.SHOW);
    } else {
      this.finish();
      this.report();
    }
  }

  private reportTour(): void {
    this.device.emit({ case: "tourState", value: this.tour });
  }

  private play(content: DemoContent): void {
    clearInterval(this.frames);
    this.paused = DemoContent.UNSPECIFIED;
    this.content = content;
    this.scene = content === DemoContent.SHOW ? DemoScene.BREATH : DemoScene.UNSPECIFIED;
    this.step = content === DemoContent.GUIDE ? 1 : 0;
    this.faders = content === DemoContent.PLAYGROUND ? DemoFaders.FOLLOW : DemoFaders.UNSPECIFIED;
    this.sceneStart = Date.now();
    if (content === DemoContent.SHOW) {
      this.frames = setInterval(() => this.frame(), FRAME_MS);
    }
    this.report();
    this.device.changed();
  }

  private finish(): void {
    clearInterval(this.frames);
    this.content = DemoContent.UNSPECIFIED;
    this.scene = DemoScene.UNSPECIFIED;
    this.step = 0;
    this.faders = DemoFaders.UNSPECIFIED;
    this.paused = DemoContent.UNSPECIFIED;
    this.closeProject();
  }

  private askProject(kind: ProjectKind): void {
    this.project = kind;
    this.device.emit({ case: "projectRequest", value: { kind, open: true } });
  }

  private closeProject(): void {
    if (this.projectOpen) {
      this.device.emit({ case: "projectRequest", value: { kind: this.project, open: false } });
      this.dropProject();
    }
  }

  private dropProject(): void {
    this.project = ProjectKind.UNSPECIFIED;
    this.offered = false;
    this.device.projectClosed();
  }

  private frame(): void {
    const elapsed = Date.now() - this.sceneStart;
    if (elapsed >= this.device.sceneMs) {
      this.scene = SCENES[(SCENES.indexOf(this.scene) + 1) % SCENES.length] ?? DemoScene.BREATH;
      this.sceneStart = Date.now();
      this.report();
      this.device.changed();
    }
    const strips = this.device
      .modules()
      .filter(({ type }) => type === ModuleType.STRIP_MASTER || type === ModuleType.STRIP_CHANNEL);
    this.device.emit({
      case: "stateUpdate",
      value: {
        controls: strips.map(({ uid }, index) => {
          const phase = elapsed / 1000 + (this.scene === DemoScene.BREATH ? 0 : index * 0.6);
          const position = Math.round((0.5 + 0.4 * Math.sin(phase)) * FADER_POSITION_MAX);
          return {
            control: { moduleUid: uid, kind: ControlKind.FADER, index: 0 },
            value: { case: "fader" as const, value: { position } },
          };
        }),
      },
    });
  }
}
