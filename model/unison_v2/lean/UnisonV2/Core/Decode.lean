import UnisonV2.Core.DyadicCarrier
import UnisonV2.Core.Tokenizer

/-!
# UNISON-08 Core: Deterministic Full-Support Decoding, Cycle Guard & Packed Word Bijection

Zero-axiom constructive Lean 4.35.0 derivation:
- Complete vocabulary partition support (ZERO top-k/top-p truncation, ZERO temperature or `rep_penalty`).
- Exact `BoundedFoldTransient` + `SelfModelDepth` verbatim suffix-cycle guard:
  detects verbatim contiguous cycles `C ++ C` of ANY period `P ≥ 2` and 4th consecutive repeats (`P = 1`),
  stepping deterministically to the next-highest full-support token WITHOUT distorting `p`.
- Exact `UInt32` (`W = 31`) & `UInt64` (`W = 63`) packed-word bijection inheriting `UNISON-01`
  with provable exclusion of negative-zero (`2^31`, `2^63`).
- Fuel-bounded terminating autoregressive decode loop with exact output length bound.
-/

namespace UnisonV2.Core.Decode

open UnisonV2.Core.DyadicCarrier UnisonV2.Core.Tokenizer

/-! ### 1. Exact Verbatim Suffix-Cycle Detection (`BoundedFoldTransient` + `SelfModelDepth`) -/

def listEqNat : List Nat → List Nat → Bool
  | [], [] => true
  | [], _ :: _ => false
  | _ :: _, [] => false
  | a :: as, b :: bs => (a == b) && listEqNat as bs

/-- Check whether `revSeq` (most-recent token FIRST) starts with two identical blocks of length `p`:
    `revSeq = C_rev ++ C_rev ++ rest` (`|C_rev| = p`). Runs in `O(p)` time without reversing! -/
def hasLeadingSquare (revSeq : List Nat) (p : Nat) : Bool :=
  if p == 0 then false
  else
    let block1 := revSeq.take p
    let block2 := (revSeq.drop p).take p
    decide (block1.length = p) && decide (block2.length = p) && listEqNat block1 block2

/-- Check whether `revSeq` starts with 4 identical tokens (`period = 1` blocked beyond `SelfModelDepth` length 3). -/
def hasQuadRepeat : List Nat → Bool
  | a :: b :: c :: d :: _ => (a == b) && (b == c) && (c == d)
  | [] => false
  | [_] => false
  | [_, _] => false
  | [_, _, _] => false

/-- Check whether appending `cand` to `revHistory` (stored most-recent first) closes ANY verbatim cycle:
    either 4 consecutive identical tokens (`P = 1`), or `C ++ C` for any `P ∈ [2 .. maxP]`. -/
def findClosedCyclePeriod (revHistory : List Nat) (cand : Nat) : Option Nat :=
  let revNext := cand :: revHistory
  if hasQuadRepeat revNext then
    some 1
  else
    let maxP := revNext.length / 2
    let rec scan (p : Nat) : Nat → Option Nat
      | 0 => none
      | fuel + 1 =>
        if hasLeadingSquare revNext p then some p
        else scan (p + 1) fuel
    if maxP < 2 then none
    else scan 2 (maxP - 1)

/-! ### 2. Full-Support Deterministic Token Selection (Zero Distortion of `p`) -/

set_option genInjectivity false in
structure DecodeWitness where
  selectedId : Nat
  rawArgmaxId : Nat
  rawArgmaxMass : Nat
  selectedMass : Nat
  cycleBlocked : Bool
  blockedPeriod : Nat

theorem DecodeWitness.mk.inj {a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5}
    (h : DecodeWitness.mk a0 a1 a2 a3 a4 a5 = DecodeWitness.mk b0 b1 b2 b3 b4 b5) :
    a0 = b0 ∧ a1 = b1 ∧ a2 = b2 ∧ a3 = b3 ∧ a4 = b4 ∧ a5 = b5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Exact deterministic full-support argmax scan over `probs : List Nat` (lowest ID wins ties). -/
def argmaxAux (idx bestId bestMass : Nat) : List Nat → Nat × Nat
  | [] => (bestId, bestMass)
  | m :: ms =>
    if bestMass < m then argmaxAux (idx + 1) idx m ms
    else argmaxAux (idx + 1) bestId bestMass ms

def fullSupportArgmax : List Nat → Nat × Nat
  | [] => (0, 0)
  | m :: ms => argmaxAux 1 0 m ms

private theorem argmaxAux_lt_bound (idx bestId bestMass : Nat) (ms : List Nat)
    (hBest : bestId < idx) :
    (argmaxAux idx bestId bestMass ms).1 < idx + ms.length := by
  induction ms generalizing idx bestId bestMass with
  | nil =>
    dsimp only [argmaxAux, List.length]
    rw [Nat.add_zero]
    exact hBest
  | cons m rest ih =>
    dsimp only [argmaxAux, List.length]
    have hShift : idx + (rest.length + 1) = (idx + 1) + rest.length := by
      rw [Nat.add_comm rest.length 1, ← Nat.add_assoc]
    rw [hShift]
    by_cases h : bestMass < m
    · rw [ite_eq_left h]
      exact ih (idx + 1) idx m (Nat.lt_succ_self idx)
    · rw [ite_eq_right h]
      exact ih (idx + 1) bestId bestMass (Nat.lt_trans hBest (Nat.lt_succ_self idx))

theorem fullSupportArgmax_in_bounds (probs : List Nat) (hNonEmpty : 0 < probs.length) :
    (fullSupportArgmax probs).1 < probs.length := by
  cases probs with
  | nil => exact False.elim (Nat.lt_irrefl 0 hNonEmpty)
  | cons m ms =>
    dsimp only [fullSupportArgmax, List.length]
    rw [Nat.add_comm ms.length 1]
    exact argmaxAux_lt_bound 1 0 m ms Nat.zero_lt_one

/-- Full-support cycle-guarded deterministic token selector: scans ALL `V` probabilities without
    truncation or modifying `probs`, selecting the highest-mass non-cycling token (lowest ID on tie). -/
def bestNonCyclingAux (revHistory : List Nat) (idx : Nat) (best : Option (Nat × Nat)) :
    List Nat → Option (Nat × Nat)
  | [] => best
  | m :: ms =>
    let isCyclic := match findClosedCyclePeriod revHistory idx with
      | some _ => true
      | none => false
    let nextBest :=
      if isCyclic then best
      else
        match best with
        | none => some (idx, m)
        | some (_, bm) => if bm < m then some (idx, m) else best
    bestNonCyclingAux revHistory (idx + 1) nextBest ms

def selectNextToken (revHistory : List Nat) (probs : List Nat) : DecodeWitness :=
  let (rawId, rawMass) := fullSupportArgmax probs
  match findClosedCyclePeriod revHistory rawId with
  | none =>
    { selectedId := rawId
      rawArgmaxId := rawId
      rawArgmaxMass := rawMass
      selectedMass := rawMass
      cycleBlocked := false
      blockedPeriod := 0 }
  | some per =>
    match bestNonCyclingAux revHistory 0 none probs with
    | some (selId, selMass) =>
      { selectedId := selId
        rawArgmaxId := rawId
        rawArgmaxMass := rawMass
        selectedMass := selMass
        cycleBlocked := true
        blockedPeriod := per }
    | none =>
      { selectedId := rawId
        rawArgmaxId := rawId
        rawArgmaxMass := rawMass
        selectedMass := rawMass
        cycleBlocked := false
        blockedPeriod := per }

private theorem bestNonCyclingAux_in_bounds (revHistory : List Nat) (idx : Nat)
    (best : Option (Nat × Nat)) (ms : List Nat)
    (hBest : ∀ id m, best = some (id, m) → id < idx) :
    ∀ id m, bestNonCyclingAux revHistory idx best ms = some (id, m) → id < idx + ms.length := by
  induction ms generalizing idx best with
  | nil =>
    intro id m hEq
    dsimp only [bestNonCyclingAux, List.length] at hEq ⊢
    rw [Nat.add_zero]
    exact hBest id m hEq
  | cons m0 rest ih =>
    intro id m hEq
    dsimp only [bestNonCyclingAux, List.length] at hEq ⊢
    have hShift : idx + (rest.length + 1) = (idx + 1) + rest.length := by
      rw [Nat.add_comm rest.length 1, ← Nat.add_assoc]
    rw [hShift]
    apply ih (idx + 1) _ _ id m hEq
    intro bid bm hNext
    cases hCyc : (match findClosedCyclePeriod revHistory idx with | some _ => true | none => false) with
    | true =>
      rw [hCyc] at hNext
      change best = some (bid, bm) at hNext
      exact Nat.lt_trans (hBest bid bm hNext) (Nat.lt_succ_self idx)
    | false =>
      rw [hCyc] at hNext
      cases best with
      | none =>
        change some (idx, m0) = some (bid, bm) at hNext
        cases hNext
        exact Nat.lt_succ_self idx
      | some p =>
        cases p with
        | mk pid pm =>
          change (if pm < m0 then some (idx, m0) else some (pid, pm)) = some (bid, bm) at hNext
          by_cases hLt : pm < m0
          · rw [ite_eq_left hLt] at hNext
            cases hNext
            exact Nat.lt_succ_self idx
          · rw [ite_eq_right hLt] at hNext
            cases hNext
            exact Nat.lt_trans (hBest bid bm rfl) (Nat.lt_succ_self idx)

/-- UNIVERSAL FULL-SUPPORT BOUNDS THEOREM:
    For any nonempty full-support partition `probs`, `selectNextToken` ALWAYS outputs a valid token ID `< probs.length`. -/
theorem selectNextToken_in_bounds (revHistory probs : List Nat) (hNonEmpty : 0 < probs.length) :
    (selectNextToken revHistory probs).selectedId < probs.length := by
  unfold selectNextToken
  dsimp only
  cases hPer : findClosedCyclePeriod revHistory (fullSupportArgmax probs).1 with
  | none => exact fullSupportArgmax_in_bounds probs hNonEmpty
  | some per =>
    cases hBest : bestNonCyclingAux revHistory 0 none probs with
    | none => exact fullSupportArgmax_in_bounds probs hNonEmpty
    | some p =>
      cases p with
      | mk sid sm =>
        have h0 : ∀ id m, (none : Option (Nat × Nat)) = some (id, m) → id < 0 := fun _ _ h => by cases h
        have hLt := bestNonCyclingAux_in_bounds revHistory 0 none probs h0 sid sm hBest
        rw [Nat.zero_add] at hLt
        exact hLt

/-! ### 3. Terminating Autoregressive Decode Loop -/

/-- Fuel-bounded deterministic decoding loop stopping on `FrameTag.eos.code` or `maxTokens`. -/
def decodeLoop (stepProbs : List Nat → List Nat) :
    Nat → List Nat → List Nat → List Nat × List DecodeWitness
  | 0, _, accRev => (accRev.reverse, [])
  | fuel + 1, revHistory, accRev =>
    let probs := stepProbs revHistory
    let w := selectNextToken revHistory probs
    if w.selectedId == FrameTag.eos.code then
      ((w.selectedId :: accRev).reverse, [w])
    else
      let (out, ws) := decodeLoop stepProbs fuel (w.selectedId :: revHistory) (w.selectedId :: accRev)
      (out, w :: ws)

/-- Universal termination & witness-length bound: `decodeLoop` emits at most `maxTokens` steps. -/
theorem decodeLoop_witness_bound (stepProbs : List Nat → List Nat)
    (maxTokens : Nat) (revHistory accRev : List Nat) :
    (decodeLoop stepProbs maxTokens revHistory accRev).2.length ≤ maxTokens := by
  induction maxTokens generalizing revHistory accRev with
  | zero => exact Nat.le_refl 0
  | succ f ih =>
    dsimp only [decodeLoop]
    cases hEos : ((selectNextToken revHistory (stepProbs revHistory)).selectedId == FrameTag.eos.code) with
    | true =>
      change [selectNextToken revHistory (stepProbs revHistory)].length ≤ f + 1
      dsimp only [List.length]
      exact Nat.succ_le_succ (Nat.zero_le f)
    | false =>
      change ((selectNextToken revHistory (stepProbs revHistory)) ::
        (decodeLoop stepProbs f ((selectNextToken revHistory (stepProbs revHistory)).selectedId :: revHistory)
          ((selectNextToken revHistory (stepProbs revHistory)).selectedId :: accRev)).2).length ≤ f + 1
      dsimp only [List.length]
      exact Nat.succ_le_succ (ih _ _)

/-! ### 4. Hardware `UInt32` (`W = 31`) & `UInt64` (`W = 63`) Packed Word Bijections -/

def packU32 {B : Nat} (x : DyadicPart B fastW) : Nat := packRaw x
def unpackU32 (B word : Nat) : Option (DyadicPart B fastW) := unpackRaw B fastW word

def packU64 {B : Nat} (x : DyadicPart B masterW) : Nat := packRaw x
def unpackU64 (B word : Nat) : Option (DyadicPart B masterW) := unpackRaw B masterW word

theorem unpackU32_packU32 {B : Nat} (x : DyadicPart B fastW) :
    unpackU32 B (packU32 x) = some x := unpackRaw_packRaw x

theorem unpackU64_packU64 {B : Nat} (x : DyadicPart B masterW) :
    unpackU64 B (packU64 x) = some x := unpackRaw_packRaw x

theorem u32_no_negative_zero (B : Nat) : unpackU32 B (2 ^ fastW) = none :=
  unpackRaw_no_negative_zero B fastW

theorem u64_no_negative_zero (B : Nat) : unpackU64 B (2 ^ masterW) = none :=
  unpackRaw_no_negative_zero B masterW

theorem packU32_fits_32bits {B : Nat} (x : DyadicPart B fastW) : packU32 x < 2 ^ 32 :=
  packRaw_lt_bound x

theorem packU64_fits_64bits {B : Nat} (x : DyadicPart B masterW) : packU64 x < 2 ^ 64 :=
  packRaw_lt_bound x

end UnisonV2.Core.Decode
