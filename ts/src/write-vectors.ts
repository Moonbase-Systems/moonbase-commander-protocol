import { mkdirSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import {
  badCrcFrame,
  protoCases,
  rawChunkFrame,
  truncatedFrame,
  unknownFieldFrame,
  unknownOneofFrame,
  encodeCase,
} from "./cases.js";

const root = resolve(dirname(fileURLToPath(import.meta.url)), "../..");
const dir = resolve(root, "vectors");
mkdirSync(dir, { recursive: true });

const files: Record<string, Uint8Array> = {
  raw_chunk: rawChunkFrame(),
  hello_unknown_field: unknownFieldFrame(),
  unknown_oneof: unknownOneofFrame(),
  bad_crc: badCrcFrame(),
  truncated: truncatedFrame(),
};

for (const entry of protoCases) {
  files[entry.name] = encodeCase(entry);
}

for (const [name, bytes] of Object.entries(files)) {
  writeFileSync(resolve(dir, `${name}.bin`), bytes);
}

console.log(`wrote ${Object.keys(files).length} vectors to ${dir}`);
