import { mkdirSync, rmSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { protoCases, vectorFiles } from "./cases.js";
import { deliveryText, secureVectorFiles } from "./secure-cases.js";
import { unlockVectorFiles } from "./unlock-cases.js";
import { updateVectorFiles } from "./update-cases.js";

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

// A file with the firmware of two modules, and the public key of its signatures.
const updateDir = resolve(dir, "update");
mkdirSync(updateDir);
const updateFiles = updateVectorFiles();
for (const [name, bytes] of Object.entries(updateFiles)) {
  writeFileSync(resolve(updateDir, `${name}.bin`), bytes);
}

// The proofs that end the shop mode, with a fixed challenge.
const unlockDir = resolve(dir, "unlock");
mkdirSync(unlockDir);
const unlockFiles = await unlockVectorFiles();
for (const [name, bytes] of Object.entries(unlockFiles)) {
  writeFileSync(resolve(unlockDir, name), bytes);
}

console.log(`wrote ${[files, secureFiles, updateFiles, unlockFiles].flatMap(Object.keys).length} vectors to ${dir}`);
