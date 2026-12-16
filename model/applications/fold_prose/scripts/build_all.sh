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
  SFT.Applications.FoldProse.CheckerSoundness \
  SFT.Applications.FoldProse.ProseSoundness \
  SFT.Applications.FoldProse.SelfHostCompiler \
  SFT.Applications.FoldProse.SelfHostCore \
  SFT.Applications.FoldProse.SelfHostBackend \
  SFT.Applications.FoldProse.SelfHostChecker \
  SFT.Applications.FoldProse.SelfHostParser \
  SFT.Applications.FoldProse.SelfHostSoundness \
  SFT.Applications.FoldProse.Admission \
  SFT.Applications.FoldProse.AutonomousTape \
  SFT.Applications.FoldProse.AutonomousTapeAdmission \
  --native SFT.Applications.FoldProse.Main \
  --out "$APP/.build/fold_prose_lean"
