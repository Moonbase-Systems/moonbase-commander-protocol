#!/usr/bin/env bash
# Host concordance: C, TypeScript and Dart on the same vectors/, the encrypted session included.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
pnpm test
(cd dart && dart pub get && dart test)
