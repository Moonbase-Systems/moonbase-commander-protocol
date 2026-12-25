import { mkdirSync, rmSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { protoCases, vectorFiles } from "./cases.js";
import { deliveryText, secureVectorFiles } from "./secure-cases.js";

const root = resolve(dirname(fileURLToPath(import.meta.url)), "../..");
const dir = resolve(root, "vectors");
rmSync(dir, { recursive: true, force: true });
mkdirSync(dir, { recursive: true });

const files = vectorFiles();
for (const [name, bytes] of Object.entries(files)) {
  writeFileSync(resolve(dir, `${name}.bin`), bytes);
}
// The messages, in order. The C and Dart tests decode and encode each of them again.
writeFileSync(resolve(dir, "messages.txt"), protoCases.map((entry) => `${entry.name}\n`).join(""));

// The encrypted session: handshakes with fixed keys, and frames in the order of frames.txt.
const secureDir = resolve(dir, "session");
mkdirSync(secureDir);
const secureFiles = await secureVectorFiles();
for (const [name, bytes] of Object.entries(secureFiles)) {
  writeFileSync(resolve(secureDir, `${name}.bin`), bytes);
}
writeFileSync(resolve(secureDir, "frames.txt"), deliveryText());

console.log(`wrote ${Object.keys(files).length + Object.keys(secureFiles).length} vectors to ${dir}`);
