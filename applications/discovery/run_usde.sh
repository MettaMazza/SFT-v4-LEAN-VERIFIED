#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
BIN="$ROOT/.lake/build/applications/discovery/usde"
if [ ! -x "$BIN" ]; then
 python3 "$ROOT/tools/build_usde.py"
fi
export SFT_DISCOVERY_SOURCE="${SFT_DISCOVERY_SOURCE:-$ROOT/reference/applications/discovery-SFT-v2}"
export SFT_USDE_OUTPUT="${SFT_USDE_OUTPUT:-$ROOT/applications/discovery/usde_reports}"
if [ "${SFT_PARTICLE_DATA+x}" != x ]; then
 export SFT_PARTICLE_DATA="$ROOT/reference/applications/particle-v0.26.2/src/particle/data"
fi
DAEMON=no
for ARG in "$@"; do
 if [ "$ARG" = --daemon ]; then DAEMON=yes; fi
done
if [ "$DAEMON" = no ]; then exec "$BIN" "$@"; fi
"$BIN" "$@" &
CHILD=$!
trap 'kill -TERM "$CHILD" 2>/dev/null || true; wait "$CHILD" 2>/dev/null || true; printf "\nUSDE Daemon stopped by user.\n"; exit 0' INT
wait "$CHILD"
