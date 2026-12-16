#!/usr/bin/env bash
set -euo pipefail
APP="$(cd "$(dirname "$0")/.." && pwd)"
BIN="$APP/.build/fold_prose_lean"
BC="$APP/.build/demos/autonomous_turing_tape.sftbc"
if [ ! -f "$BC" ]; then
  "$BIN" compile "$APP/demos/autonomous_turing_tape.fp" "$BC" >/dev/null
fi
exec "$BIN" play "$BC"
