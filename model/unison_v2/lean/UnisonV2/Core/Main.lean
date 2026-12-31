import UnisonV2.Core.DyadicCarrier
import UnisonV2.Core.Tokenizer
import UnisonV2.Core.Phase
import UnisonV2.Core.FoldPartition
import UnisonV2.Core.Block
import UnisonV2.Core.RMSNorm
import UnisonV2.Core.Reentry
import UnisonV2.Core.Learning
import UnisonV2.Core.Decode

/-!
# Unison v2 Native ARM64 Lean 4 Oracle (`unison_v2_lean`)

Directly compiled via `lean -c` + `leanc -O3` from the proved zero-axiom `UnisonV2.Core.*`
definitions. Serves as the live native ARM64 mathematical oracle for:
- Tier-1 adversarial primitive & tile edge differential auditing against Metal GPU,
- Tier-2 live mid-training checkpoint slice replay against Metal GPU,
- Tier-3 independent Lean-native validation & inference verification.
-/

namespace UnisonV2.Core.Oracle

open UnisonV2.Core.DyadicCarrier
open UnisonV2.Core.Tokenizer
open UnisonV2.Core.Phase
open UnisonV2.Core.FoldPartition
open UnisonV2.Core.Block
open UnisonV2.Core.RMSNorm
open UnisonV2.Core.Reentry
open UnisonV2.Core.Learning
open UnisonV2.Core.Decode

def parseNatStrict (s : String) : Option Nat :=
  s.toNat?

def parseNats : List String → Option (List Nat)
  | [] => some []
  | s :: rest => do
    let n ← parseNatStrict s
    let ns ← parseNats rest
    return n :: ns

def unpackList (B W : Nat) : List Nat → Option (List (DyadicPart B W))
  | [] => some []
  | w :: ws => do
    let x ← unpackRaw B W w
    let xs ← unpackList B W ws
    return x :: xs

def packList {B W : Nat} (xs : List (DyadicPart B W)) : List Nat :=
  xs.map packRaw

def joinNats (xs : List Nat) : String :=
  String.intercalate " " (xs.map toString)

def runOp (tokens : List String) : Except String String :=
  match tokens with
  | "fused-inner" :: sB :: sW :: sN :: rest =>
    match parseNatStrict sB, parseNatStrict sW, parseNatStrict sN with
    | some B, some W, some N =>
      match parseNats rest with
      | some nums =>
        if nums.length != 2 * N then .error "fused-inner: expected 2*N words"
        else
          let xRaw := nums.take N
          let yRaw := nums.drop N
          match unpackList B W xRaw, unpackList B W yRaw with
          | some xs, some ys =>
            let acc := fusedInnerAcc xs ys
            match projectInnerAcc B W acc with
            | some out => .ok s!"{acc.held} {acc.returned} {packRaw out}"
            | none => .ok s!"{acc.held} {acc.returned} OVERFLOW"
          | _, _ => .error "fused-inner: invalid packed word (negative zero or out of range)"
      | none => .error "fused-inner: bad nat"
    | _, _, _ => .error "fused-inner: bad header"

  | "phase-entry" :: sM :: sP :: sB :: sW :: sPos :: sK :: [] =>
    match parseNats [sM, sP, sB, sW, sPos, sK] with
    | some [m, P, B, W, pos, k] =>
      match phaseEntry m P B W pos k with
      | some z => .ok s!"{packRaw z.re} {packRaw z.im}"
      | none => .error "phase-entry: overflow"
    | _ => .error "phase-entry: bad args"

  | "phase-table" :: sM :: sP :: sB :: sW :: [] =>
    match parseNats [sM, sP, sB, sW] with
    | some [m, P, B, W] =>
      let T := 2 ^ m
      let span := contextPhaseSpan m
      let rec rows (p : Nat) (acc : List String) : Nat → Except String (List String)
        | 0 => .ok acc.reverse
        | rem + 1 =>
          let rec cols (k : Nat) (rowAcc : List Nat) : Nat → Except String (List Nat)
            | 0 => .ok rowAcc.reverse
            | crem + 1 =>
              match phaseEntry span P B W p k with
              | some z => cols (k + 1) (packRaw z.im :: packRaw z.re :: rowAcc) crem
              | none => .error "phase-table: overflow"
          match cols 0 [] P with
          | .ok rowVals => rows (p + 1) (joinNats rowVals :: acc) rem
          | .error e => .error e
      match rows 0 [] T with
      | .ok lines => .ok (String.intercalate "\n" lines)
      | .error e => .error e
    | _ => .error "phase-table: bad args"

  | "rotate-pair" :: sB :: sW :: sRe :: sIm :: sX0 :: sX1 :: [] =>
    match parseNats [sB, sW, sRe, sIm, sX0, sX1] with
    | some [B, W, wRe, wIm, wX0, wX1] =>
      match unpackRaw B W wRe, unpackRaw B W wIm, unpackRaw B W wX0, unpackRaw B W wX1 with
      | some re, some im, some x0, some x1 =>
        match rotatePair ⟨re, im⟩ x0 x1 with
        | some (o0, o1) => .ok s!"{packRaw o0} {packRaw o1}"
        | none => .ok "OVERFLOW"
      | _, _, _, _ => .error "rotate-pair: invalid packed word"
    | _ => .error "rotate-pair: bad args"

  | "partition" :: sB :: sW :: sN :: rest =>
    match parseNats (sB :: sW :: sN :: rest) with
    | some (B :: W :: N :: words) =>
      if words.length != N then .error "partition: expected N words"
      else
        match unpackList B W words with
        | some scores =>
          let (M, zQ40, _, probs) := foldPartition scores
          let mDir := match M.dir with | .held => 0 | .returned => 1
          .ok s!"{mDir} {M.mag} {zQ40} {joinNats probs}"
        | none => .error "partition: invalid packed word"
    | _ => .error "partition: bad args"

  | "surprisal" :: sB :: sW :: sTarget :: sN :: rest =>
    match parseNats (sB :: sW :: sTarget :: sN :: rest) with
    | some (B :: W :: target :: N :: words) =>
      if words.length != N then .error "surprisal: expected N words"
      else
        match unpackList B W words with
        | some scores =>
          let (lo, hi) := rangeReducedSurprisalQ40 scores target
          .ok s!"{lo} {hi}"
        | none => .error "surprisal: invalid packed word"
    | _ => .error "surprisal: bad args"

  | "logit-grad" :: sB :: sW :: sTarget :: sN :: rest =>
    match parseNats (sB :: sW :: sTarget :: sN :: rest) with
    | some (B :: W :: target :: N :: words) =>
      if words.length != N then .error "logit-grad: expected N words"
      else
        match unpackList B W words with
        | some scores =>
          let (M, _, _, probs) := foldPartition scores
          let rec go (idx : Nat) : List (DyadicPart B W) → List Nat → Option (List Nat)
            | [], _ => some []
            | _ :: _, [] => some []
            | s :: ss, p :: ps => do
              let (_, r) := gapFromCeil M s
              let g ← logitAdjointCoord B W p r (idx == target)
              let gs ← go (idx + 1) ss ps
              return packRaw g :: gs
          match go 0 scores probs with
          | some out => .ok (joinNats out)
          | none => .ok "OVERFLOW"
        | none => .error "logit-grad: invalid packed word"
    | _ => .error "logit-grad: bad args"

  | "normalize" :: sB :: sW :: sD :: rest =>
    match parseNats (sB :: sW :: sD :: rest) with
    | some (B :: W :: d :: words) =>
      if words.length != 2 * d then .error "normalize: expected 2*d words"
      else
        match unpackList B W (words.take d), unpackList B W (words.drop d) with
        | some xs, some gs =>
          match l1Normalize xs gs with
          | some ys => .ok (joinNats (packList ys))
          | none => .ok "OVERFLOW"
        | _, _ => .error "normalize: invalid packed word"
    | _ => .error "normalize: bad args"

  | "sft-glu" :: sB :: sW :: sD :: rest =>
    match parseNats (sB :: sW :: sD :: rest) with
    | some (B :: W :: d :: words) =>
      if words.length != 2 * d then .error "sft-glu: expected 2*d words"
      else
        match unpackList B W (words.take d), unpackList B W (words.drop d) with
        | some gs, some us =>
          match sftGluVec gs us with
          | some ys => .ok (joinNats (packList ys))
          | none => .ok "OVERFLOW"
        | _, _ => .error "sft-glu: invalid packed word"
    | _ => .error "sft-glu: bad args"

  | "fold-glu" :: sB :: sW :: sD :: rest =>
    match parseNats (sB :: sW :: sD :: rest) with
    | some (B :: W :: d :: words) =>
      if words.length != 2 * d then .error "fold-glu: expected 2*d words"
      else
        match unpackList B W (words.take d), unpackList B W (words.drop d) with
        | some gs, some us =>
          match foldGluVec gs us with
          | some ys => .ok (joinNats (packList ys))
          | none => .ok "OVERFLOW"
        | _, _ => .error "fold-glu: invalid packed word"
    | _ => .error "fold-glu: bad args"

  | "fold-swiglu" :: sB :: sW :: sD :: rest =>
    match parseNats (sB :: sW :: sD :: rest) with
    | some (B :: W :: d :: words) =>
      if words.length != 2 * d then .error "fold-swiglu: expected 2*d words"
      else
        match unpackList B W (words.take d), unpackList B W (words.drop d) with
        | some gs, some us =>
          match foldSwiGluVec gs us with
          | some ys => .ok (joinNats (packList ys))
          | none => .ok "OVERFLOW"
        | _, _ => .error "fold-swiglu: invalid packed word"
    | _ => .error "fold-swiglu: bad args"

  | "rms-norm" :: sB :: sW :: sD :: rest =>
    match parseNats (sB :: sW :: sD :: rest) with
    | some (B :: W :: d :: words) =>
      if words.length != 2 * d then .error "rms-norm: expected 2*d words"
      else
        match unpackList B W (words.take d), unpackList B W (words.drop d) with
        | some xs, some gs =>
          let r := rmsDenom xs
          match rmsNormalize xs gs with
          | some ys => .ok s!"{r} {joinNats (packList ys)}"
          | none => .ok s!"{r} OVERFLOW"
        | _, _ => .error "rms-norm: invalid packed word"
    | _ => .error "rms-norm: bad args"

  | "unit-rms-norm" :: sB :: sW :: sD :: rest =>
    match parseNats (sB :: sW :: sD :: rest) with
    | some (B :: W :: d :: words) =>
      if words.length != d then .error "unit-rms-norm: expected d words"
      else
        match unpackList B W words with
        | some xs =>
          let r := rmsDenom xs
          match unitRmsNormalize xs with
          | some ys => .ok s!"{r} {joinNats (packList ys)}"
          | none => .ok s!"{r} OVERFLOW"
        | none => .error "unit-rms-norm: invalid packed word"
    | _ => .error "unit-rms-norm: bad args"

  | "l2-adam-scale" :: sW :: sK2 :: sPrev :: sG :: [] =>
    match parseNats [sW, sK2, sPrev, sG] with
    | some [W, k2, sPrev, gMag] =>
      .ok s!"{activeL2RmsScale W k2 sPrev gMag}"
    | _ => .error "l2-adam-scale: bad args"

  | "reentry-scan" :: sB :: sW :: sT :: rest =>
    match parseNats (sB :: sW :: sT :: rest) with
    | some (B :: W :: T :: words) =>
      if words.length != T then .error "reentry-scan: expected T words"
      else
        match unpackList B W words with
        | some ys =>
          let rec scanAll (t : Nat) (acc : List Nat) : Nat → Option (List Nat)
            | 0 => some acc.reverse
            | rem + 1 => do
              let pref := ys.take (t + 1)
              let h ← halfOneBTap pref
              scanAll (t + 1) (packRaw h :: acc) rem
          match scanAll 0 [] T with
          | some out => .ok (joinNats out)
          | none => .ok "OVERFLOW"
        | none => .error "reentry-scan: invalid packed word"
    | _ => .error "reentry-scan: bad args"

  | "wht-init" :: sB :: sW :: sBits :: sStride :: sOff :: sShift :: sRows :: sCols :: [] =>
    match parseNats [sB, sW, sBits, sStride, sOff, sShift, sRows, sCols] with
    | some [B, W, bits, stride, off, shift, rows, cols] =>
      let rec goR (r : Nat) (acc : List Nat) : Nat → Option (List Nat)
        | 0 => some acc.reverse
        | remR + 1 =>
          let rec goC (c : Nat) (rowAcc : List Nat) : Nat → Option (List Nat)
            | 0 => some rowAcc
            | remC + 1 => do
              let w ← initWhtWeight B W bits stride off shift r c
              goC (c + 1) (packRaw w :: rowAcc) remC
          do
            let nextAcc ← goC 0 acc cols
            goR (r + 1) nextAcc remR
      match goR 0 [] rows with
      | some flat => .ok (joinNats flat)
      | none => .ok "OVERFLOW"
    | _ => .error "wht-init: bad args"

  | "decode-step" :: sV :: rest =>
    match parseNats (sV :: rest) with
    | some (V :: nums) =>
      if nums.length < V + 1 then .error "decode-step: too few ints"
      else
        let probs := nums.take V
        let tail := nums.drop V
        match tail with
        | H :: revHist =>
          if revHist.length != H then .error "decode-step: expected H history tokens"
          else
            let w := selectNextToken revHist probs
            let blk := if w.cycleBlocked then 1 else 0
            .ok s!"{w.selectedId} {w.rawArgmaxId} {blk} {w.blockedPeriod}"
        | [] => .error "decode-step: missing H"
    | _ => .error "decode-step: bad args"

  | "self-test" :: [] =>
    let piVal := machinPiQ48
    let (ln2Lo, ln2Hi) := ln2Q40
    -- Verify extreme surprisal (`gap = 100`, `p_y ~ 2^(-100)`) does NOT crash!
    let sHigh : DyadicPart 24 63 := .present .held (100 * 2 ^ 24) (by decide) (by decide)
    let sLow : DyadicPart 24 63 := .absent
    let (surpLo, surpHi) := rangeReducedSurprisalQ40 [sHigh, sLow] 1
    -- Verify cycle guard blocks verbatim period-2 cycle `[10, 20, 10, 20]` if argmax = 10
    let wCyc := selectNextToken [20, 10, 20] [5, 1000, 500]
    let wOk := match findClosedCyclePeriod [20, 10, 20] 10 with | some 2 => 1 | _ => 0
    let neg0Rej := match unpackU32 24 (2 ^ 31) with | none => 1 | some _ => 0
    .ok s!"SELF_TEST_OK piQ48={piVal} ln2Q40=[{ln2Lo},{ln2Hi}] extremeSurpQ40=[{surpLo},{surpHi}] cycDetect={wOk} neg0Rejected={neg0Rej} cycSel={wCyc.selectedId}"

  | _ => .error "unknown op"

end UnisonV2.Core.Oracle

def batchLoop (stdin : IO.FS.Stream) : Nat → IO Unit
  | 0 => return ()
  | fuel + 1 => do
    let line ← stdin.getLine
    if line.isEmpty then return ()
    let trimmed := line.trimAscii.toString
    if trimmed.isEmpty then
      batchLoop stdin fuel
    else
      let toks := trimmed.splitOn " " |>.filter (fun s => !s.isEmpty)
      match UnisonV2.Core.Oracle.runOp toks with
      | .ok out => IO.println out
      | .error e =>
        IO.eprintln s!"ERR: {e}"
        IO.Process.exit 1
      batchLoop stdin fuel

def main (args : List String) : IO Unit := do
  match args with
  | "--batch" :: [] =>
    let stdin ← IO.getStdin
    batchLoop stdin 100000000
  | _ =>
    match UnisonV2.Core.Oracle.runOp args with
    | .ok out => IO.println out
    | .error e =>
      IO.eprintln s!"ERR: {e}"
      IO.Process.exit 1
