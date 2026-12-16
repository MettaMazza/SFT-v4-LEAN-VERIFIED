#!/usr/bin/env bash
set -euo pipefail
APP="$(cd "$(dirname "$0")/.." && pwd)"
echo "========================================================"
echo "  FoldProse Interactive Demos — ErnosLabs.com Showcase  "
echo "========================================================"
echo "  1) Hello World & Live SFT Lab         (hello_world.fp)"
echo "  2) Fold Labyrinth: Path to the One    (fold_labyrinth.fp)"
echo "  3) Autonomous Turing Tape & Halting   (autonomous_turing_tape.fp)"
echo "========================================================"
printf "Choose a demo [1/2/3]: "
read -r choice
case "$choice" in
  1) exec "$APP/demos/run_hello.sh" ;;
  2) exec "$APP/play_game.sh" ;;
  3) exec "$APP/demos/run_tape.sh" ;;
  *) echo "Unknown choice: $choice" >&2; exit 1 ;;
esac
