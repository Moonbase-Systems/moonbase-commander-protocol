import { mkdirSync, rmSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { protoCases, vectorFiles } from "./cases.js";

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

console.log(`wrote ${Object.keys(files).length} vectors to ${dir}`);
