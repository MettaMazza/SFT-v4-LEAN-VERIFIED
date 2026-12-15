#!/usr/bin/env bash
set -euo pipefail
APP="$(cd "$(dirname "$0")/.." && pwd)"
exec python3 -B "$APP/build.py" \
  SFT.Applications.FoldProse.Values \
  SFT.Applications.FoldProse.Types \
  SFT.Applications.FoldProse.Syntax \
  SFT.Applications.FoldProse.Lexer \
  SFT.Applications.FoldProse.Parser \
  SFT.Applications.FoldProse.EmitProse \
  SFT.Applications.FoldProse.Checker \
  SFT.Applications.FoldProse.Semantics \
  SFT.Applications.FoldProse.Bytecode \
  SFT.Applications.FoldProse.VM \
  SFT.Applications.FoldProse.Compiler \
  SFT.Applications.FoldProse.Soundness \
  SFT.Applications.FoldProse.CodecSoundness \
  SFT.Applications.FoldProse.Admission \
  --native SFT.Applications.FoldProse.Main \
  --out "$APP/.build/fold_prose_lean"
