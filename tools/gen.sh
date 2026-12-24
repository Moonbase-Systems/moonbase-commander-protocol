#!/usr/bin/env bash
# Regenerate nanopb C, protobuf-es TypeScript and Dart from proto/moonbase/commander/v1/protocol.proto.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PROTO="$ROOT/proto/moonbase/commander/v1/protocol.proto"
NANOPB_GEN="$ROOT/tools/nanopb/generator/nanopb_generator.py"

mkdir -p "$ROOT/c/generated" "$ROOT/ts/src/gen"

python3 "$NANOPB_GEN" \
    -I "$ROOT/proto" \
    -I "$ROOT/tools/nanopb/generator/proto" \
    -D "$ROOT/c/generated" \
    --strip-path \
    "$PROTO"

PLUGIN="$ROOT/ts/node_modules/.bin/protoc-gen-es"
if [[ ! -x "$PLUGIN" ]]; then
    echo "protoc-gen-es not found. Run pnpm install from the repo root." >&2
    exit 1
fi

protoc \
    --plugin="protoc-gen-es=$PLUGIN" \
    --es_out="$ROOT/ts/src/gen" \
    --es_opt=target=ts \
    -I "$ROOT/proto/moonbase/commander/v1" \
    -I "$ROOT/proto" \
    "$PROTO"

if ! command -v protoc-gen-dart >/dev/null; then
    echo "protoc-gen-dart not found. Run: dart pub global activate protoc_plugin 25.1.0, and add ~/.pub-cache/bin to PATH." >&2
    exit 1
fi
mkdir -p "$ROOT/dart/lib/src/gen"
protoc \
    --dart_out="$ROOT/dart/lib/src/gen" \
    -I "$ROOT/proto/moonbase/commander/v1" \
    "$PROTO"
