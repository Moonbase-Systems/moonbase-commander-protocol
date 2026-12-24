import { create, fromBinary, toBinary } from "@bufbuild/protobuf";
import {
  FileFormat,
  Link,
  LinkError,
  ProfileSchema,
  PROTOCOL_VERSION,
  RequestKind,
  ResultCode,
  type CommanderMessage,
  type Inventory,
  type KeyFileList,
  type Mapping,
  type PowerStatus,
  type Profile,
  type ProfileList,
} from "@moonbase/commander-protocol";

const LOG_LINES = 40;

/** The smallest host: it accepts the version, keeps what the device says and sends what the page asks for. */
export class Host {
  name = "";
  versionFits = true;
  inventory?: Inventory;
  profiles?: ProfileList;
  profile?: Profile;
  power?: PowerStatus;
  files?: KeyFileList;
  progress = "";
  log: string[] = [];
  private link?: Link;

  constructor(private readonly changed: () => void) {}

  get connected(): boolean {
    return this.link !== undefined && this.name !== "";
  }

  /** The callbacks for the link that carries this host. */
  readonly handlers = {
    onMessage: (message: CommanderMessage) => this.receive(message),
    onTransfer: (_: unknown, content: Uint8Array) => {
      this.profile = fromBinary(ProfileSchema, content);
      this.changed();
      return ResultCode.OK;
    },
  };

  attach(link: Link): void {
    this.link = link;
  }

  detach(): void {
    this.link?.close();
    this.link = undefined;
    this.name = "";
    this.inventory = this.profiles = this.profile = this.power = this.files = undefined;
    this.note("brak łącza");
  }

  ask(kind: RequestKind): void {
    this.link?.send({ case: "request", value: { kind } });
  }

  async readProfile(id: number): Promise<void> {
    await this.report("odczyt profilu", this.link?.command({ case: "profileRead", value: { id } }));
  }

  /** Puts the mapping in the place of the one with the same control, page and gesture, and writes the profile. */
  async map(mapping: Mapping): Promise<void> {
    if (this.profile === undefined) {
      return;
    }
    const place = ({ control, page, gesture }: Mapping) => `${control?.moduleUid}/${control?.kind}/${control?.index}/${page}/${gesture}`;
    const profile = create(ProfileSchema, {
      ...this.profile,
      mappings: [...this.profile.mappings.filter((other) => place(other) !== place(mapping)), mapping],
    });
    const { id, revision } = this.profile;
    const code = await this.report(
      "zapis profilu",
      this.link?.transfer({ case: "profile", value: { id, baseRevision: revision } }, toBinary(ProfileSchema, profile)).done,
    );
    if (code === ResultCode.OK) {
      await this.readProfile(id);
    }
  }

  async sendFile(name: string, format: FileFormat, content: Uint8Array<ArrayBuffer>): Promise<void> {
    const id = new Uint8Array(await crypto.subtle.digest("SHA-256", content)).slice(0, 8);
    await this.report(
      `plik ${name}`,
      this.link?.transfer({ case: "keyFile", value: { id, format, name, length: content.length } }, content, (sent, total) => {
        this.progress = `${Math.round((sent / total) * 100)}%`;
        this.changed();
      }).done,
    );
  }

  private receive(message: CommanderMessage): void {
    const { body } = message;
    switch (body.case) {
      case "hello": {
        this.name = body.value.name;
        this.versionFits = body.value.protocolVersion === PROTOCOL_VERSION;
        this.link?.send({
          case: "helloAck",
          value: { protocolVersion: PROTOCOL_VERSION, accepted: this.versionFits, unixTimeMs: BigInt(Date.now()) },
        });
        break;
      }
      case "inventory":
        this.inventory = body.value;
        break;
      case "profileList":
        this.profiles = body.value;
        break;
      case "powerStatus":
        this.power = body.value;
        break;
      case "keyFileList":
        this.files = body.value;
        break;
      case "moduleEvent":
        this.link?.send({ case: "request", value: { kind: RequestKind.INVENTORY } });
        break;
    }
    this.note(`${body.case} ${JSON.stringify(body.value, (key, value) => (key === "$typeName" ? undefined : plain(value)))}`);
  }

  private async report(what: string, result: Promise<ResultCode | void> | undefined): Promise<ResultCode> {
    let code = ResultCode.FAILED;
    let text = "brak łącza";
    try {
      if (result !== undefined) {
        code = (await result) ?? ResultCode.OK;
        text = ResultCode[code];
      }
    } catch (error) {
      if (error instanceof LinkError) {
        code = error.code;
        text = error.message;
      } else {
        throw error;
      }
    }
    this.note(`${what}: ${text}`);
    return code;
  }

  private note(line: string): void {
    this.log = [...this.log, line].slice(-LOG_LINES);
    this.changed();
  }
}

function plain(value: unknown): unknown {
  if (typeof value === "bigint") {
    return value.toString();
  }
  return value instanceof Uint8Array ? [...value].map((byte) => byte.toString(16).padStart(2, "0")).join("") : value;
}
