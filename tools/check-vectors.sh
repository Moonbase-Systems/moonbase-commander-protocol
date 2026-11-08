#!/usr/bin/env bash
# Host concordance: nanopb in C and protobuf-es in TypeScript, same vectors/.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
pnpm test
