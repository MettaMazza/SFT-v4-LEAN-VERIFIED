#!/usr/bin/env bash
set -euo pipefail
APP="$(cd "$(dirname "$0")" && pwd)"
BIN="$APP/.build/fold_prose_lean"
BC="$APP/.build/demos/fold_labyrinth.sftbc"
if [ ! -x "$BIN" ]; then
  echo "Error: native FoldProse binary not built yet at $BIN" >&2
  exit 1
fi
if [ ! -f "$BC" ]; then
  mkdir -p "$(dirname "$BC")"
  "$BIN" compile "$APP/demos/fold_labyrinth.fp" "$BC" >/dev/null
fi
exec "$BIN" play "$BC"
