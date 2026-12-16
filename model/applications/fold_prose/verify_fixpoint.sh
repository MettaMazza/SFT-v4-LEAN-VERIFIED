#!/usr/bin/env bash
set -euo pipefail

APP="$(cd "$(dirname "$0")" && pwd)"
BIN="$APP/.build/fold_prose_lean"
OUT="$APP/.build/fixpoint"
mkdir -p "$OUT" "$APP/.build/demos"

sys_sha256() {
  if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  else
    sha256sum "$1" | awk '{print $1}'
  fi
}

echo "=================================================================="
echo "  FoldProse 3-Stage Self-Hosting Fixpoint & Parity Verification   "
echo "=================================================================="

if [ ! -x "$BIN" ]; then
  echo "[FAIL] boot0 binary missing at $BIN" >&2
  exit 1
fi

echo ""
echo "[1/7] Running boot0 built-in self-test (5-gate Engine + live SHA-256)..."
"$BIN" self-test

echo ""
echo "[2/7] Stage 0 -> Stage 1: Lean boot0 compiles compiler.fp..."
"$BIN" compile "$APP/compiler.fp" "$OUT/stage1.sftbc"

echo ""
echo "[3/7] Stage 1 -> Stage 2: stage1.sftbc compiles compiler.fp on SFT-VM..."
"$BIN" run "$OUT/stage1.sftbc" --source "$APP/compiler.fp" --fuel 1000000 > "$OUT/stage2.sftbc"

echo ""
echo "[4/7] Stage 2 -> Stage 3: stage2.sftbc compiles compiler.fp on SFT-VM..."
"$BIN" run "$OUT/stage2.sftbc" --source "$APP/compiler.fp" --fuel 1000000 > "$OUT/stage3.sftbc"

H1_SFT="$("$BIN" sha256 "$OUT/stage1.sftbc")"
H2_SFT="$("$BIN" sha256 "$OUT/stage2.sftbc")"
H3_SFT="$("$BIN" sha256 "$OUT/stage3.sftbc")"
H1_SYS="$(sys_sha256 "$OUT/stage1.sftbc")"
H2_SYS="$(sys_sha256 "$OUT/stage2.sftbc")"
H3_SYS="$(sys_sha256 "$OUT/stage3.sftbc")"

echo "  stage1.sftbc SHA-256 (SFT / sys): $H1_SFT / $H1_SYS"
echo "  stage2.sftbc SHA-256 (SFT / sys): $H2_SFT / $H2_SYS"
echo "  stage3.sftbc SHA-256 (SFT / sys): $H3_SFT / $H3_SYS"

cmp -s "$OUT/stage1.sftbc" "$OUT/stage2.sftbc"
cmp -s "$OUT/stage2.sftbc" "$OUT/stage3.sftbc"
if [ "$H1_SFT" != "$H2_SFT" ] || [ "$H2_SFT" != "$H3_SFT" ] || [ "$H1_SFT" != "$H1_SYS" ]; then
  echo "[FAIL] Fixpoint hash mismatch!" >&2
  exit 1
fi
echo "[PASS] 3-STAGE BYTE-IDENTICAL SELF-COMPILATION FIXPOINT REACHED!"
echo "       SHA-256 = $H1_SFT ($(wc -c < "$OUT/stage1.sftbc" | tr -d ' ') bytes, $(wc -l < "$OUT/stage1.sftbc" | tr -d ' ') instructions/lines)"

verify_program() {
  local name="$1"
  local fp="$2"
  local input_file="${3:-}"
  "$BIN" compile "$fp" "$OUT/${name}_boot0.sftbc" >/dev/null
  "$BIN" run "$OUT/stage2.sftbc" --source "$fp" --fuel 1000000 > "$OUT/${name}_stage2.sftbc"
  cmp -s "$OUT/${name}_boot0.sftbc" "$OUT/${name}_stage2.sftbc"
  local hb="$("$BIN" sha256 "$OUT/${name}_boot0.sftbc")"
  if [ -n "$input_file" ]; then
    "$BIN" eval "$fp" --input "$input_file" > "$OUT/${name}_eval.out"
    "$BIN" run "$OUT/${name}_boot0.sftbc" --input "$input_file" > "$OUT/${name}_boot0.out"
    "$BIN" run "$OUT/${name}_stage2.sftbc" --input "$input_file" > "$OUT/${name}_stage2.out"
  else
    "$BIN" eval "$fp" > "$OUT/${name}_eval.out"
    "$BIN" run "$OUT/${name}_boot0.sftbc" > "$OUT/${name}_boot0.out"
    "$BIN" run "$OUT/${name}_stage2.sftbc" > "$OUT/${name}_stage2.out"
  fi
  cmp -s "$OUT/${name}_eval.out" "$OUT/${name}_boot0.out"
  cmp -s "$OUT/${name}_boot0.out" "$OUT/${name}_stage2.out"
  echo "[PASS] $name: boot0 == stage2 bytecode (sha256:$hb) AND eval == boot0 == stage2 runtime parity!"
}

echo ""
echo "[5/7] Verifying Demo 1 (hello_world.fp), Demo 2 (fold_labyrinth.fp), Demo 3 (autonomous_turing_tape.fp), and SFT Physics suite..."
verify_program "hello_world" "$APP/demos/hello_world.fp" "$APP/demos/hello_playthrough.txt"
cp "$OUT/hello_world_stage2.sftbc" "$APP/.build/demos/hello_world.sftbc"

verify_program "fold_labyrinth" "$APP/demos/fold_labyrinth.fp" "$APP/demos/labyrinth_playthrough.txt"
cp "$OUT/fold_labyrinth_stage2.sftbc" "$APP/.build/demos/fold_labyrinth.sftbc"

verify_program "autonomous_turing_tape" "$APP/demos/autonomous_turing_tape.fp" "$APP/demos/tape_playthrough.txt"
cp "$OUT/autonomous_turing_tape_stage2.sftbc" "$APP/.build/demos/autonomous_turing_tape.sftbc"

verify_program "pos_sft_physics" "$APP/tests/pos_sft_physics.fp"

echo ""
echo "[6/7] Verifying canonical Fluid Prose emit-prose round-trip..."
"$BIN" emit-prose "$APP/demos/hello_world.fp" > "$OUT/hello_reemit.fp"
"$BIN" run "$OUT/stage2.sftbc" --source "$OUT/hello_reemit.fp" --fuel 1000000 > "$OUT/hello_reemit.sftbc"
"$BIN" run "$OUT/hello_reemit.sftbc" --input "$APP/demos/hello_playthrough.txt" > "$OUT/hello_reemit.out"
cmp -s "$OUT/hello_world_eval.out" "$OUT/hello_reemit.out"
echo "[PASS] Fluid Prose emit-prose -> stage2 compile -> SFT-VM output exact match!"

echo ""
echo "[7/7] Verifying negative SFT controls on BOTH boot0 and self-hosted stage2..."
for neg in neg_zero.fp neg_negative.fp neg_float.fp neg_nonexhaustive.fp; do
  if "$BIN" check "$APP/tests/$neg" >/dev/null 2>&1; then
    echo "[FAIL] boot0 erroneously accepted $neg" >&2
    exit 1
  fi
  s2out="$("$BIN" run "$OUT/stage2.sftbc" --source "$APP/tests/$neg" --fuel 1000000)"
  if [[ "$s2out" != COMPILE\ ERROR:* ]]; then
    echo "[FAIL] stage2 erroneously accepted $neg: $s2out" >&2
    exit 1
  fi
  echo "  [PASS] rejected $neg (stage2: $s2out)"
done

echo ""
echo "=================================================================="
echo "  ALL 7 FOLDPROSE FIXPOINT & PARITY CHECKS PASSED!                "
echo "=================================================================="
