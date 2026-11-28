#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
BIN="$ROOT/.lake/build/applications/discovery/discovery_max"
if [ ! -x "$BIN" ]; then
 python3 "$ROOT/tools/build_discovery_max.py"
fi
export SFT_DISCOVERY_SOURCE="${SFT_DISCOVERY_SOURCE:-$ROOT/reference/applications/discovery-SFT-v2}"
export SFT_DISCOVERY_REPORTS="${SFT_DISCOVERY_REPORTS:-$ROOT/applications/discovery/reports}"
exec "$BIN" "$@"
