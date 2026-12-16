import SFT.Foundation.FoldFibres
import SFT.Mathematics.OrbitLoopCompletion
import SFT.Computation.HaltingBoundary
import SFT.Applications.FoldProse.Values

/-!
# FoldProse Layer 15: Autonomous SFT Turing Tape & Integrated Halting Problem Resolution

Constructive, zero-axiom (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 ofReduceBool`)
computational proof inside Smithian Fold Theory (SFT v4) unifying:

1. **Single-Fraction Autonomous Fold Tape**: Every finite binary tape encodes into a single
   reduced positive SFT `Part` `p/q ∈ (0, 1]` with zero external head pointers and zero
   blank-zero arrays; `foldPart` autonomously shifts the tape left one cell at a time.
2. **Bidirectional Reversible Two-Fraction Turing Tape (`TapeReg := Part × Part`)**:
   Exact bijective left/right tape motion (`stepLeft_stepRight`, `stepRight_stepLeft`) and
   head rewriting (`readHead_writeHead`, `writeHead_preserves_rest`) with structural `one`
   (`1/1`) representing empty half-tapes (no semantic zero).
3. **Total Zero-Axiom Autonomous-Tape Halting Resolution (`decideAutonomousTape`)**:
   Every reduced `Part` `p/q` (`q = 2^a · m`, `m` odd) is constructively decided in finite
   time as either:
   - `haltsAtOne a` (dyadic `m = 1`: lands on `1/1` at exact step `a`, never earlier), or
   - `periodicOrbit a m T` (`m > 1`: NEVER reaches `1/1` at any step `n : Nat`, and enters
     an exact periodic orbit of minimal period `T = ord_m(2) ≤ m` at exact step `a`).
4. **Multi-State Reversible SFT Turing Machine & Certified Halt/Loop Decider (`tmRunCertified`)**:
   Soundness proof (`tmRunCertified_sound`) proving that `certifiedLoop` witnesses a true
   perpetual infinite loop that never halts at any future step `t : Nat`, plus verified
   concrete machines (Binary Incrementer, Even-Ones Parity Recognizer, Perpetual Oscillator).
5. **Unified SFT Halting Reconciliation (`sft_halting_reconciliation`)**:
   Reconciles total constructive decidability on every positive SFT tape and certified
   finite-support SFT Turing machine with SFT's Halting Boundary Law
   (`SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded`, `SFT-COMP-CBL-HALTING-001`).
-/

namespace SFT.Applications.FoldProse.AutonomousTape

open SFT.Foundation.ExactOperations
open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactValueIdentity
open SFT.Foundation.FractionReduction
open SFT.Foundation.FoldDynamics
open SFT.Foundation.FoldPhaseLaws
open SFT.Foundation.FoldFibres
open SFT.Mathematics.OrbitOrderIdentity
open SFT.Mathematics.OrbitBinaryDepth
open SFT.Mathematics.OrbitOrderExistence
open SFT.Mathematics.OrbitLoopCompletion
open SFT.Applications.FoldProse.Values

/-! ### 0. Constructive Helper Lemmas (Zero Axioms) -/

private theorem bool_not_not (b : Bool) : (!(!b)) = b := by
  cases b <;> rfl

private theorem nat_mul_two_eq_add (n : Nat) : n * 2 = n + n := by
  rw [Nat.mul_succ, Nat.mul_one]

private theorem nat_eq_zero_of_lt_one {n : Nat} (h : n < 1) : n = 0 :=
  Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ h)

private theorem nat_mod_two_cases (n : Nat) : n % 2 = 0 ∨ n % 2 = 1 := by
  have hlt : n % 2 < 2 := Nat.mod_lt n (by decide)
  cases h : n % 2 with
  | zero => exact Or.inl rfl
  | succ k =>
    rw [h] at hlt
    have hk : k = 0 := nat_eq_zero_of_lt_one (Nat.lt_of_succ_lt_succ hlt)
    rw [hk]
    exact Or.inr rfl

private theorem nat_div_two_mul_two (q : Nat) (heven : q % 2 = 0) : 2 * (q / 2) = q := by
  have h := remainderQuotient q 2 (by decide)
  rw [heven, Nat.zero_add] at h
  exact h

private theorem nat_div_two_lt {q : Nat} (hpos : 0 < q) (heven : q % 2 = 0) : q / 2 < q := by
  have hmul : 2 * (q / 2) = q := nat_div_two_mul_two q heven
  have hq2pos : 0 < q / 2 := by
    apply Nat.pos_of_ne_zero
    intro hz
    rw [hz, Nat.mul_zero] at hmul
    exact Nat.ne_of_gt hpos hmul.symm
  calc
    q / 2 = q / 2 + 0 := (Nat.add_zero _).symm
    _ < q / 2 + q / 2 := Nat.add_lt_add_left hq2pos _
    _ = 2 * (q / 2) := (Nat.two_mul _).symm
    _ = q := hmul

private theorem nat_div_two_pos {q : Nat} (hpos : 0 < q) (heven : q % 2 = 0) : 0 < q / 2 := by
  have hmul : 2 * (q / 2) = q := nat_div_two_mul_two q heven
  apply Nat.pos_of_ne_zero
  intro hz
  rw [hz, Nat.mul_zero] at hmul
  exact Nat.ne_of_gt hpos hmul.symm

private theorem nat_pow_two_pos (a : Nat) : 0 < 2 ^ a :=
  Nat.pow_pos (by decide)

private theorem nat_eq_one_of_pos_le_one {n : Nat} (hp : 0 < n) (hle : n ≤ 1) : n = 1 :=
  Nat.le_antisymm hle hp

private theorem part_eq_one_of_den_one (x : Part) (hd : x.denominator = 1) : x = one := by
  have hb := x.throughOne
  rw [hd] at hb
  exact partEquality x one (Nat.le_antisymm hb x.positive) hd

private theorem part_den_one_iff (x : Part) : x.denominator = 1 ↔ x = one := by
  constructor
  · exact part_eq_one_of_den_one x
  · intro h; rw [h]; rfl

/-! ### 1. Single-Fraction Autonomous SFT Fold Tape -/

/-- Read the head cell bit from an autonomous Fold tape fraction `x ∈ (0, 1]`.
    `true` (`1`) iff `x > 1/2`, `false` (`0`) iff `x ≤ 1/2`. -/
def tapeBit (x : Part) : Bool :=
  decide (x.denominator < x.numerator + x.numerator)

/-- Prepend a single cell bit `b` onto an autonomous Fold tape fraction `y ∈ (0, 1]`
    via the exact lower (`y/2`) or upper (`(y+1)/2`) SFT Fold preimage. -/
def tapeUndo (y : Part) (b : Bool) : Part :=
  if b then (preimages y).2 else (preimages y).1

/-- Iterate autonomous Fold shifts `n` steps from tape fraction `x`. -/
def tapeWalk : Nat → Part → Part
  | 0, x => x
  | n + 1, x => foldPart (tapeWalk n x)

/-- Read `n` consecutive cells from an autonomous Fold tape fraction `x` by shifting
    autonomously with `foldPart`. -/
def tapeReadBits : Nat → Part → List Bool
  | 0, _ => []
  | n + 1, x => tapeBit x :: tapeReadBits n (foldPart x)

/-- Rewind a bit list `bs` onto a tail tape fraction `y`. -/
def tapeRewind : List Bool → Part → Part
  | [], y => y
  | b :: bs, y => tapeUndo (tapeRewind bs y) b

/-- Encode any finite binary tape `bs` into a single reduced positive SFT `Part` anchored at `one`. -/
def tapeEncode (bs : List Bool) : Part :=
  tapeRewind bs one

theorem foldPart_one : foldPart one = one := rfl

theorem tapeWalk_zero (x : Part) : tapeWalk 0 x = x := rfl

theorem tapeWalk_succ (n : Nat) (x : Part) : tapeWalk (n + 1) x = foldPart (tapeWalk n x) := rfl

theorem tapeWalk_succ_left (n : Nat) (x : Part) : tapeWalk (n + 1) x = tapeWalk n (foldPart x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change foldPart (tapeWalk (n + 1) x) = foldPart (tapeWalk n (foldPart x))
    rw [ih]

theorem tapeWalk_add (a b : Nat) (x : Part) : tapeWalk (a + b) x = tapeWalk b (tapeWalk a x) := by
  induction b with
  | zero => rfl
  | succ b ih =>
    rw [Nat.add_succ, tapeWalk_succ, ih, tapeWalk_succ]

theorem tapeWalk_one (n : Nat) : tapeWalk n one = one := by
  induction n with
  | zero => rfl
  | succ n ih => rw [tapeWalk_succ, ih, foldPart_one]

/-- Folding after prepending bit `b` recovers the tail tape identically. -/
theorem fold_tapeUndo (x : Part) (b : Bool) : foldPart (tapeUndo x b) = x := by
  cases b with
  | false => exact firstGeneratedPreimageValid x
  | true => exact upperFoldsToImage x

/-- Rewinding the read head bit onto the Fold-shifted tape recovers `x` identically. -/
theorem tapeUndo_fold (x : Part) : tapeUndo (foldPart x) (tapeBit x) = x := by
  unfold tapeUndo tapeBit
  cases Nat.lt_or_ge x.denominator (x.numerator + x.numerator) with
  | inr hle =>
    rw [ite_eq_right (fun e => Nat.not_lt_of_ge hle (of_decide_eq_true e))]
    exact firstHalfRecovered x hle
  | inl hlt =>
    rw [ite_eq_left (decide_eq_true hlt)]
    cases preimageExhaustion x (foldPart x) rfl with
    | inr e => exact e.symm
    | inl e =>
      have hlow : (preimages (foldPart x)).1.numerator + (preimages (foldPart x)).1.numerator ≤
          (preimages (foldPart x)).1.denominator :=
        lowerOnFirstHalf (foldPart x)
      have hgt : (preimages (foldPart x)).1.denominator <
          (preimages (foldPart x)).1.numerator + (preimages (foldPart x)).1.numerator :=
        (congrArg (fun z => z.denominator < z.numerator + z.numerator) e).mp hlt
      exact False.elim (Nat.not_lt_of_ge hlow hgt)

/-- Reading the head bit of `tapeUndo x b` recovers `b` identically. -/
theorem tapeBit_tapeUndo (x : Part) (b : Bool) : tapeBit (tapeUndo x b) = b := by
  have h := tapeUndo_fold (tapeUndo x b)
  rw [fold_tapeUndo] at h
  cases eb : tapeBit (tapeUndo x b) with
  | false =>
    rw [eb] at h
    cases b with
    | false => rfl
    | true => exact False.elim (generatedPreimagesDistinct x h)
  | true =>
    rw [eb] at h
    cases b with
    | false => exact False.elim (generatedPreimagesDistinct x h.symm)
    | true => rfl

/-- Exact multi-step tape recovery from `n` observed bits and the shifted tail fraction. -/
theorem tapeRecovery (n : Nat) (x : Part) : tapeRewind (tapeReadBits n x) (tapeWalk n x) = x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [tapeWalk_succ_left, tapeReadBits, tapeRewind, ih (foldPart x), tapeUndo_fold]

/-- Every finite bit history `bs` rewinds onto any tail `y` and replays verbatim under `foldPart`. -/
theorem tapeEveryHistory (bs : List Bool) (y : Part) :
    tapeReadBits bs.length (tapeRewind bs y) = bs ∧
      tapeWalk bs.length (tapeRewind bs y) = y := by
  induction bs with
  | nil => exact ⟨rfl, rfl⟩
  | cons b bs ih =>
    change tapeReadBits (bs.length + 1) (tapeUndo (tapeRewind bs y) b) = b :: bs ∧
      tapeWalk (bs.length + 1) (tapeUndo (tapeRewind bs y) b) = y
    constructor
    · rw [tapeReadBits, tapeBit_tapeUndo, fold_tapeUndo, ih.1]
    · rw [tapeWalk_succ_left, fold_tapeUndo, ih.2]

/-- **Theorem (Exact Autonomous Single-Fraction Tape Encoding)**:
    Every finite binary tape `bs` encodes into `tapeEncode bs` and reads back identically
    under autonomous Fold shifts, landing cleanly on structural One (`1/1`) at step `bs.length`. -/
theorem tapeEncode_exact (bs : List Bool) :
    tapeReadBits bs.length (tapeEncode bs) = bs ∧
      tapeWalk bs.length (tapeEncode bs) = one :=
  tapeEveryHistory bs one

/-- **Theorem (Autonomous Left-Shift Law)**:
    One application of `foldPart` shifts the entire tape left by one cell with no head pointer. -/
theorem tapeShift_exact (n : Nat) (x : Part) :
    (tapeReadBits (n + 1) x).tail = tapeReadBits n (foldPart x) := rfl

/-- Concrete historical witness: `[1,1,0,1,1,1,0]` encodes to `111/128` and replays exactly. -/
theorem historicalTape_exact :
    tapeEncode [true, true, false, true, true, true, false] =
      normalizePart 111 128 (by decide) (by decide) ∧
    tapeReadBits 7 (normalizePart 111 128 (by decide) (by decide)) =
      [true, true, false, true, true, true, false] ∧
    tapeWalk 7 (normalizePart 111 128 (by decide) (by decide)) = one := by
  refine ⟨rfl, rfl, rfl⟩

/-! ### 2. Bidirectional Reversible Two-Fraction Autonomous Turing Tape -/

set_option genInjectivity false in
structure TapeReg where
  left : Part
  right : Part

theorem TapeReg.mk.inj {l1 r1 l2 r2 : Part} (h : TapeReg.mk l1 r1 = TapeReg.mk l2 r2) :
    l1 = l2 ∧ r1 = r2 := by
  cases h; exact ⟨rfl, rfl⟩

/-- Empty two-sided SFT tape: both half-tapes hold structural `one` (`1/1`), never semantic zero. -/
def emptyTape : TapeReg := ⟨one, one⟩

/-- Push bit `b` onto the left half-tape (complement-encoded so `one` represents empty left tape). -/
def pushLeft (l : Part) (b : Bool) : Part :=
  tapeUndo l (!b)

/-- Read the top bit from the left half-tape. -/
def topLeft (l : Part) : Bool :=
  !(tapeBit l)

/-- Read the cell currently under the Turing head (top bit of `right`). -/
def readHead (r : TapeReg) : Bool :=
  tapeBit r.right

/-- Overwrite only the cell under the Turing head while preserving the rest of both half-tapes. -/
def writeHead (r : TapeReg) (b : Bool) : TapeReg :=
  ⟨r.left, tapeUndo (foldPart r.right) b⟩

/-- Move the Turing head one cell right: Fold-shift `right`, push popped bit onto `left`. -/
def stepRight (r : TapeReg) : TapeReg :=
  ⟨pushLeft r.left (tapeBit r.right), foldPart r.right⟩

/-- Move the Turing head one cell left: Fold-pop `left`, preimage-push bit back onto `right`. -/
def stepLeft (r : TapeReg) : TapeReg :=
  ⟨foldPart r.left, tapeUndo r.right (topLeft r.left)⟩

/-- Iterate a tape-register endomorphism `n` times. -/
def runTape (f : TapeReg → TapeReg) : Nat → TapeReg → TapeReg
  | 0, r => r
  | n + 1, r => f (runTape f n r)

theorem topLeft_pushLeft (l : Part) (b : Bool) :
    topLeft (pushLeft l b) = b ∧ foldPart (pushLeft l b) = l := by
  unfold topLeft pushLeft
  rw [tapeBit_tapeUndo, fold_tapeUndo, bool_not_not]
  exact ⟨rfl, rfl⟩

theorem pushLeft_fold_topLeft (l : Part) :
    pushLeft (foldPart l) (topLeft l) = l := by
  unfold pushLeft topLeft
  rw [bool_not_not, tapeUndo_fold]

/-- **Theorem (Universal Left-After-Right Tape Bijectivity)**:
    Moving right then left recovers EVERY two-fraction SFT tape `(L, R)` with zero information loss. -/
theorem stepLeft_stepRight (r : TapeReg) : stepLeft (stepRight r) = r := by
  cases r with
  | mk l rt =>
    unfold stepLeft stepRight
    dsimp only
    have hp := topLeft_pushLeft l (tapeBit rt)
    rw [hp.1, hp.2, tapeUndo_fold]

/-- **Theorem (Universal Right-After-Left Tape Bijectivity)**:
    Moving left then right recovers EVERY two-fraction SFT tape `(L, R)` with zero information loss. -/
theorem stepRight_stepLeft (r : TapeReg) : stepRight (stepLeft r) = r := by
  cases r with
  | mk l rt =>
    unfold stepRight stepLeft
    dsimp only
    rw [tapeBit_tapeUndo, fold_tapeUndo, pushLeft_fold_topLeft]

private theorem runTape_first (f : TapeReg → TapeReg) (n : Nat) (r : TapeReg) :
    runTape f (n + 1) r = runTape f n (f r) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (runTape f (n + 1) r) = f (runTape f n (f r))
    rw [ih]

private theorem runTape_cancel (f g : TapeReg → TapeReg) (h : ∀ r, g (f r) = r)
    (n : Nat) (r : TapeReg) : runTape g n (runTape f n r) = r := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [runTape_first g]
    change runTape g n (g (f (runTape f n r))) = r
    rw [h, ih]

/-- **Theorem (Multi-Step Bidirectional Tape Reversibility)**:
    Arbitrary `n`-step right/left tape motions invert each other identically in both directions. -/
theorem tapeReversible_bothDirections (n : Nat) (r : TapeReg) :
    runTape stepLeft n (runTape stepRight n r) = r ∧
      runTape stepRight n (runTape stepLeft n r) = r :=
  ⟨runTape_cancel stepRight stepLeft stepLeft_stepRight n r,
   runTape_cancel stepLeft stepRight stepRight_stepLeft n r⟩

/-- **Theorem (Exact Head Write Read-Back)**: Reading immediately after writing returns the written bit. -/
theorem readHead_writeHead (r : TapeReg) (b : Bool) : readHead (writeHead r b) = b := by
  unfold readHead writeHead
  dsimp only
  exact tapeBit_tapeUndo (foldPart r.right) b

/-- **Theorem (Write Locality)**: Writing the head cell preserves the entire left half-tape and
    every cell strictly to the right of the head. -/
theorem writeHead_preserves_rest (r : TapeReg) (b : Bool) :
    (writeHead r b).left = r.left ∧ foldPart (writeHead r b).right = foldPart r.right :=
  ⟨rfl, fold_tapeUndo (foldPart r.right) b⟩

/-- **Theorem (Write Idempotence & No-Op Preservation)**: -/
theorem writeHead_idempotent (r : TapeReg) (b1 b2 : Bool) :
    writeHead (writeHead r b1) b2 = writeHead r b2 := by
  unfold writeHead
  dsimp only
  rw [fold_tapeUndo]

theorem writeHead_readHead (r : TapeReg) : writeHead r (readHead r) = r := by
  cases r with
  | mk l rt =>
    unfold writeHead readHead
    dsimp only
    rw [tapeUndo_fold]

/-! ### 3. Total Zero-Axiom Autonomous-Tape Halting Resolution -/

/-- Exact agreement between SFT's `ExactCast.castNumerator (r + r) q` and `OrbitOrderIdentity.foldRank r q`. -/
theorem castNumerator_double_eq_foldRank (r q : Nat) (hr : 0 < r) (hle : r ≤ q) :
    SFT.Foundation.ExactCast.castNumerator (r + r) q = foldRank r q := by
  have hq : 0 < q := Nat.lt_of_lt_of_le hr hle
  unfold foldRank
  rw [nat_mul_two_eq_add]
  cases Nat.lt_or_ge (r + r) q with
  | inl hlt =>
    have hmod : (r + r) % q = r + r := moduloBelow (r + r) q hq hlt
    have hne : (r + r) % q ≠ 0 := by rw [hmod]; exact Nat.ne_of_gt (Nat.add_pos_left hr r)
    rw [ite_eq_right hne, hmod]
    exact SFT.Foundation.ExactCast.castRetains (r + r) q hq (Nat.le_of_lt hlt)
  | inr hge =>
    cases Nat.lt_or_eq_of_le hge with
    | inr heq =>
      have hmod : (r + r) % q = 0 := by rw [← heq]; exact moduloSelf q hq
      rw [ite_eq_left hmod, ← heq]
      exact SFT.Foundation.ExactCast.castRetains q q hq (Nat.le_refl q)
    | inl hgt =>
      have hrem_pos : 0 < (r + r) - q := SFT.Foundation.ExactCast.subtractPositive (r + r) q hgt
      have hrem_le : (r + r) - q ≤ q := by
        have hadd : r + r ≤ q + q := Nat.add_le_add hle hle
        exact cancelAddedBound ((r + r) - q) q q (by
          rw [subtractAdd (r + r) q (Nat.le_of_lt hgt)]
          exact hadd)
      have hcast : SFT.Foundation.ExactCast.castNumerator (r + r) q = (r + r) - q := by
        rw [SFT.Foundation.ExactCast.castRemoves (r + r) q hq hgt]
        exact SFT.Foundation.ExactCast.castRetains ((r + r) - q) q hq hrem_le
      have hmod_step : (r + r) % q = ((r + r) - q) % q :=
        moduloRemoves (r + r) q hq (Nat.le_of_lt hgt)
      cases Nat.lt_or_eq_of_le hrem_le with
      | inl hrem_lt =>
        have hmod : (r + r) % q = (r + r) - q := hmod_step.trans (moduloBelow _ q hq hrem_lt)
        have hne : (r + r) % q ≠ 0 := by rw [hmod]; exact Nat.ne_of_gt hrem_pos
        rw [ite_eq_right hne, hmod, hcast]
      | inr hrem_eq =>
        have hmod : (r + r) % q = 0 := hmod_step.trans (by rw [hrem_eq]; exact moduloSelf q hq)
        rw [ite_eq_left hmod, hcast, hrem_eq]

private theorem foldRank_scale (g r q : Nat) (hg : 0 < g) (hq : 0 < q) :
    foldRank (g * r) (g * q) = g * foldRank r q := by
  unfold foldRank
  rw [mulAssoc, moduloScale g (r * 2) q hg hq]
  cases Nat.eq_zero_or_pos ((r * 2) % q) with
  | inl hz =>
    rw [hz, Nat.mul_zero]
    rfl
  | inr hpos =>
    have hnz : (r * 2) % q ≠ 0 := Nat.ne_of_gt hpos
    have hgnz : g * ((r * 2) % q) ≠ 0 := Nat.ne_of_gt (Nat.mul_pos hg hpos)
    rw [ite_eq_right hgnz, ite_eq_right hnz]

/-- Folding a normalized fraction `normalizePart r q` equals normalizing `foldRank r q / q`. -/
theorem foldPart_normalizePart_eq_foldRank (r q : Nat) (hr : 0 < r) (hle : r ≤ q) :
    foldPart (normalizePart r q hr hle) =
      normalizePart (foldRank r q) q (foldRankBounds r q (Nat.lt_of_lt_of_le hr hle)).1
        (foldRankBounds r q (Nat.lt_of_lt_of_le hr hle)).2 := by
  rw [SFT.Foundation.FoldCastLaws.foldNormalized r q hr hle]
  have hc := castNumerator_double_eq_foldRank r q hr hle
  apply normalizedRepresents
  rw [hc]
  exact normalizedValuePreserved (foldRank r q) q
    (foldRankBounds r q (Nat.lt_of_lt_of_le hr hle)).1
    (Nat.lt_of_lt_of_le hr hle)

/-- **Exact Bridge Theorem**: `n` autonomous Fold shifts on any reduced `Part` `x` equal the
    normalized `rankIterate` state `(rankIterate x.numerator x.denominator n) / x.denominator`. -/
theorem tapeWalk_eq_normalizePart (x : Part) (n : Nat) :
    tapeWalk n x =
      normalizePart (rankIterate x.numerator x.denominator n) x.denominator
        (iterateBounds x.numerator x.denominator n x.positive x.throughOne).1
        (iterateBounds x.numerator x.denominator n x.positive x.throughOne).2 := by
  induction n with
  | zero =>
    exact (normalizationStable x).symm
  | succ n ih =>
    rw [tapeWalk_succ, ih]
    exact foldPart_normalizePart_eq_foldRank
      (rankIterate x.numerator x.denominator n) x.denominator
      (iterateBounds x.numerator x.denominator n x.positive x.throughOne).1
      (iterateBounds x.numerator x.denominator n x.positive x.throughOne).2

/-- Exact reduced denominator of the autonomous Fold tape at step `n`. -/
theorem tapeWalk_denominator_eq_executed (x : Part) (n : Nat) :
    (tapeWalk n x).denominator = executedDenominator x.numerator x.denominator n := by
  rw [tapeWalk_eq_normalizePart x n]
  exact actualNormalizedDenominator x.numerator x.denominator n x.positive x.throughOne

/-- Constructive fuel-bounded 2-adic factorization `q = 2^a · m` with `m` odd. -/
def decomposeTwoAux : Nat → Nat → Nat × Nat
  | 0, q => (0, q)
  | fuel + 1, q =>
    if q % 2 == 0 then
      let res := decomposeTwoAux fuel (q / 2)
      (res.1 + 1, res.2)
    else
      (0, q)

def decomposeTwo (q : Nat) : Nat × Nat :=
  decomposeTwoAux q q

private theorem decomposeTwoAux_spec :
    ∀ (fuel q : Nat), 0 < q → q ≤ fuel →
      0 < (decomposeTwoAux fuel q).2 ∧
      (decomposeTwoAux fuel q).2 % 2 = 1 ∧
      q = 2 ^ (decomposeTwoAux fuel q).1 * (decomposeTwoAux fuel q).2
  | 0, q, hpos, hle =>
    False.elim (Nat.not_lt_of_ge hle hpos)
  | fuel + 1, q, hpos, hle => by
    change 0 < (if q % 2 == 0 then let res := decomposeTwoAux fuel (q / 2); (res.1 + 1, res.2) else (0, q)).2 ∧
      (if q % 2 == 0 then let res := decomposeTwoAux fuel (q / 2); (res.1 + 1, res.2) else (0, q)).2 % 2 = 1 ∧
      q = 2 ^ (if q % 2 == 0 then let res := decomposeTwoAux fuel (q / 2); (res.1 + 1, res.2) else (0, q)).1 *
        (if q % 2 == 0 then let res := decomposeTwoAux fuel (q / 2); (res.1 + 1, res.2) else (0, q)).2
    cases hmod : nat_mod_two_cases q with
    | inr hodd =>
      have hne : (q % 2 == 0) = false := by
        rw [hodd]; rfl
      rw [hne]
      exact ⟨hpos, hodd, (Nat.one_mul q).symm⟩
    | inl heven =>
      have heq : (q % 2 == 0) = true := by
        rw [heven]; rfl
      rw [heq]
      dsimp only
      have hq2pos : 0 < q / 2 := nat_div_two_pos hpos heven
      have hq2lt : q / 2 < q := nat_div_two_lt hpos heven
      have hq2le : q / 2 ≤ fuel := Nat.le_of_lt_succ (Nat.lt_of_lt_of_le hq2lt hle)
      have ih := decomposeTwoAux_spec fuel (q / 2) hq2pos hq2le
      refine ⟨ih.1, ih.2.1, ?_⟩
      calc
        q = 2 * (q / 2) := (nat_div_two_mul_two q heven).symm
        _ = 2 * (2 ^ (decomposeTwoAux fuel (q / 2)).1 * (decomposeTwoAux fuel (q / 2)).2) :=
          congrArg (Nat.mul 2) ih.2.2
        _ = (2 * 2 ^ (decomposeTwoAux fuel (q / 2)).1) * (decomposeTwoAux fuel (q / 2)).2 :=
          (mulAssoc 2 _ _).symm
        _ = 2 ^ ((decomposeTwoAux fuel (q / 2)).1 + 1) * (decomposeTwoAux fuel (q / 2)).2 := by
          rw [Nat.pow_succ, Nat.mul_comm (2 ^ (decomposeTwoAux fuel (q / 2)).1) 2]

/-- **Theorem (Constructive 2-Adic Decomposition)**:
    Every positive denominator `q` decomposes constructively as `q = 2^a · m` with `0 < m` and `m % 2 = 1`. -/
theorem decomposeTwo_spec (q : Nat) (hq : 0 < q) :
    0 < (decomposeTwo q).2 ∧
    (decomposeTwo q).2 % 2 = 1 ∧
    q = 2 ^ (decomposeTwo q).1 * (decomposeTwo q).2 :=
  decomposeTwoAux_spec q q hq (Nat.le_refl q)

/-- **Theorem (Exact Dyadic Halting Law)**:
    Every reduced `Part` `x` with dyadic denominator `x.denominator = 2^a` HALTS AT ONE (`1/1`)
    at exact step `a`, is strictly proper (`≠ one`) for every earlier step `k < a`, and remains
    fixed at `one` for all steps `a + k`. -/
theorem dyadic_halts_at_one (x : Part) (a : Nat) (hd : x.denominator = 2 ^ a) :
    tapeWalk a x = one ∧
    (∀ k, k < a → tapeWalk k x ≠ one) ∧
    (∀ k, tapeWalk (a + k) x = one) := by
  have hd1 : x.denominator = 2 ^ a * 1 := hd.trans (Nat.mul_one (2 ^ a)).symm
  have hred : Nat.gcd x.numerator (2 ^ a * 1) = 1 := hd1 ▸ x.reduced
  have hat : (tapeWalk a x).denominator = 1 := by
    rw [tapeWalk_denominator_eq_executed x a, hd1]
    exact executedDenominatorAtDepth x.numerator 1 a (by decide) hred
  have hwalk_a : tapeWalk a x = one := part_eq_one_of_den_one (tapeWalk a x) hat
  refine ⟨hwalk_a, ?_, ?_⟩
  · intro k hk heq
    have hden_eq : (tapeWalk k x).denominator = 1 := by rw [heq]; rfl
    have hfirst := firstOddDenominatorAtDepth x.numerator 1 a (by decide) (by decide) hred
    have heven : (executedDenominator x.numerator (2 ^ a * 1) k) % 2 = 0 := hfirst.2.1 k hk
    rw [← hd1, ← tapeWalk_denominator_eq_executed x k, hden_eq] at heven
    exact (by decide : (1 : Nat) ≠ 0) heven
  · intro k
    rw [tapeWalk_add, hwalk_a, tapeWalk_one]

/-- **Theorem (Exact Non-Dyadic Non-Halting Law)**:
    Every reduced `Part` `x` whose denominator `q = 2^a · m` has an odd core `m > 1`
    NEVER reaches structural One (`1/1`) at ANY step `n : Nat`. -/
theorem nonDyadic_never_halts_at_one (x : Part) (a m : Nat)
    (hm : 1 < m) (hodd : m % 2 = 1) (hd : x.denominator = 2 ^ a * m) :
    ∀ n : Nat, tapeWalk n x ≠ one := by
  have hm_pos : 0 < m := Nat.lt_trans (by decide) hm
  have hred : Nat.gcd x.numerator (2 ^ a * m) = 1 := hd ▸ x.reduced
  have hfirst := firstOddDenominatorAtDepth x.numerator m a hm_pos hodd hred
  intro n heq
  have hden1 : (tapeWalk n x).denominator = 1 := by rw [heq]; rfl
  cases Nat.lt_or_ge n a with
  | inl hlt =>
    have heven : (executedDenominator x.numerator (2 ^ a * m) n) % 2 = 0 := hfirst.2.1 n hlt
    rw [← hd, ← tapeWalk_denominator_eq_executed x n, hden1] at heven
    exact (by decide : (1 : Nat) ≠ 0) heven
  | inr hge =>
    have hsplit : n = a + (n - a) := (subtractAdd n a hge).symm.trans (Nat.add_comm (n - a) a)
    have hden_m : (tapeWalk n x).denominator = m := by
      rw [hsplit, tapeWalk_denominator_eq_executed x (a + (n - a)), hd]
      exact hfirst.2.2 (n - a)
    rw [hden1] at hden_m
    exact Nat.ne_of_lt hm hden_m

/-- **Theorem (Exact Minimal Periodic Orbit Law for Non-Dyadic Autonomous Tapes)**:
    Every reduced `Part` `x` with `x.denominator = 2^a · m` (`m > 1`, `m` odd) enters the
    odd-denominator core at step `a` and orbits forever with exact minimal period `T = ord_m(2)`. -/
theorem nonDyadic_exact_periodic_orbit (x : Part) (a m T : Nat)
    (hm : 1 < m) (hodd : m % 2 = 1) (hd : x.denominator = 2 ^ a * m)
    (hord : FirstBinaryOrder m T) :
    tapeWalk (a + T) x = tapeWalk a x ∧
    (∀ j, 0 < j → j < T → tapeWalk (a + j) x ≠ tapeWalk a x) ∧
    (∀ k : Nat, tapeWalk (a + k * T) x = tapeWalk a x) := by
  have hm_pos : 0 < m := Nat.lt_trans (by decide) hm
  have hred : Nat.gcd x.numerator (2 ^ a * m) = 1 := hd ▸ x.reduced
  let y := tapeWalk a x
  have hy_den : y.denominator = m := by
    change (tapeWalk a x).denominator = m
    rw [tapeWalk_denominator_eq_executed x a, hd]
    exact executedDenominatorAtDepth x.numerator m a hm_pos hred
  have hy_red : Nat.gcd y.numerator m = 1 := hy_den ▸ y.reduced
  have hy_le : y.numerator ≤ m := hy_den ▸ y.throughOne
  have hret_iff : ∀ k : Nat, tapeWalk k y = y ↔ (2 ^ k) % m = 1 % m := by
    intro k
    have hstep : tapeWalk k y =
        normalizePart (rankIterate y.numerator m k) m
          (iterateBounds y.numerator m k y.positive hy_le).1
          (iterateBounds y.numerator m k y.positive hy_le).2 := by
      rw [tapeWalk_eq_normalizePart y k]
      cases hy_den
      rfl
    have hden_k : (tapeWalk k y).denominator = m := by
      change (tapeWalk k (tapeWalk a x)).denominator = m
      rw [← tapeWalk_add a k x, tapeWalk_denominator_eq_executed x (a + k), hd]
      exact executedDenominatorAfterDepth x.numerator m a k hm_pos hodd hred
    have hgcd_k : Nat.gcd (rankIterate y.numerator m k) m = 1 := by
      have hk_den : m / Nat.gcd (rankIterate y.numerator m k) m = m := by
        have h1 : (tapeWalk k y).denominator = m / Nat.gcd (rankIterate y.numerator m k) m := by
          rw [hstep]; rfl
        exact h1.symm.trans hden_k
      have hdiv : Nat.gcd (rankIterate y.numerator m k) m ∣ m := (gcdDivides _ _).2
      obtain ⟨c, hc⟩ := hdiv
      let g := Nat.gcd (rankIterate y.numerator m k) m
      have hgpos : 0 < g := gcdPositive (rankIterate y.numerator m k) m hm_pos
      have hc_eq : c = m := by
        have hdm : (g * c) / g = c := divisionMultiple g c hgpos
        have hm_div : m / g = c := (congrArg (fun z => z / g) hc).trans hdm
        exact hm_div.symm.trans hk_den
      rw [hc_eq] at hc
      have hmul : m * g = m * 1 :=
        (Nat.mul_comm m g).trans (hc.symm.trans (Nat.mul_one m).symm)
      exact Nat.le_antisymm
        (Nat.le_of_mul_le_mul_left (Nat.le_of_eq hmul) hm_pos)
        (Nat.le_of_mul_le_mul_left (Nat.le_of_eq hmul.symm) hm_pos)
    have hnum_k : (tapeWalk k y).numerator = rankIterate y.numerator m k := by
      rw [hstep]
      change (rankIterate y.numerator m k) / Nat.gcd (rankIterate y.numerator m k) m = _
      rw [hgcd_k]
      have h1m : rankIterate y.numerator m k = 1 * rankIterate y.numerator m k := (Nat.one_mul _).symm
      exact (congrArg (fun z => z / 1) h1m).trans (divisionMultiple 1 (rankIterate y.numerator m k) (by decide))
    constructor
    · intro heq
      have hnr : rankIterate y.numerator m k = y.numerator := by
        rw [← hnum_k, heq]
      exact (exactExecutedReturnIffOrder y.numerator m k y.positive hy_le hy_red).mp hnr
    · intro hmod
      have hnr : rankIterate y.numerator m k = y.numerator :=
        (exactExecutedReturnIffOrder y.numerator m k y.positive hy_le hy_red).mpr hmod
      exact partEquality (tapeWalk k y) y (hnum_k.trans hnr) (hden_k.trans hy_den.symm)
  have hret_T : tapeWalk (a + T) x = y := by
    rw [tapeWalk_add]
    exact (hret_iff T).mpr hord.2.1
  refine ⟨hret_T, ?_, ?_⟩
  · intro j hjpos hjlt heq
    rw [tapeWalk_add] at heq
    exact hord.2.2 j hjpos hjlt ((hret_iff j).mp heq)
  · intro k
    induction k with
    | zero =>
      rw [Nat.zero_mul, Nat.add_zero]
    | succ k ih =>
      rw [Nat.succ_mul, ← Nat.add_assoc, tapeWalk_add (a + k * T) T x, ih]
      rw [← tapeWalk_add a T x]
      exact hret_T

-- Constructive halting verdict for any autonomous SFT Fold tape `x ∈ (0, 1]`.
set_option genInjectivity false in
inductive AutonomousVerdict where
  | haltsAtOne : (transientDepth : Nat) → AutonomousVerdict
  | periodicOrbit : (transientDepth : Nat) → (oddCore : Nat) → (period : Nat) → AutonomousVerdict

theorem AutonomousVerdict.haltsAtOne.inj {a1 a2 : Nat}
    (h : AutonomousVerdict.haltsAtOne a1 = AutonomousVerdict.haltsAtOne a2) : a1 = a2 := by
  cases h; rfl

theorem AutonomousVerdict.periodicOrbit.inj {a1 m1 t1 a2 m2 t2 : Nat}
    (h : AutonomousVerdict.periodicOrbit a1 m1 t1 = AutonomousVerdict.periodicOrbit a2 m2 t2) :
    a1 = a2 ∧ m1 = m2 ∧ t1 = t2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

/-- **Total Constructive Autonomous-Tape Halting Decider**:
    For every reduced positive SFT `Part` `x = p/q ∈ (0, 1]`, computes in guaranteed finite
    steps either `haltsAtOne a` (dyadic) or `periodicOrbit a m T` (non-dyadic odd core `m > 1`
    with exact minimal binary order `T = ord_m(2)`). -/
def decideAutonomousTape (x : Part) : AutonomousVerdict :=
  let dec := decomposeTwo x.denominator
  let a := dec.1
  let m := dec.2
  if m == 1 then
    .haltsAtOne a
  else
    match firstOrderThrough m m with
    | some T => .periodicOrbit a m T
    | none => .periodicOrbit a m m

/-- **Headline Theorem (Total Soundness & Completeness of Autonomous-Tape Halting Resolution)**:
    For EVERY SFT `Part` `x ∈ (0, 1]`, `decideAutonomousTape x` always terminates and produces a
    self-verifying complete classification:
    - Case `haltsAtOne a`: `x.denominator = 2^a`, `tapeWalk a x = one`, strictly proper for all
      `k < a`, and fixed at `one` forever after.
    - Case `periodicOrbit a m T`: `1 < m`, `m % 2 = 1`, `x.denominator = 2^a · m`,
      `FirstBinaryOrder m T`, `T ≤ m`, `∀ n, tapeWalk n x ≠ one` (provably NEVER halts!),
      and `tapeWalk` enters an exact minimal periodic cycle of period `T` right at step `a`. -/
theorem decideAutonomousTape_sound_complete (x : Part) :
    match decideAutonomousTape x with
    | .haltsAtOne a =>
      x.denominator = 2 ^ a ∧
      tapeWalk a x = one ∧
      (∀ k, k < a → tapeWalk k x ≠ one) ∧
      (∀ k, tapeWalk (a + k) x = one)
    | .periodicOrbit a m T =>
      1 < m ∧ m % 2 = 1 ∧
      x.denominator = 2 ^ a * m ∧
      FirstBinaryOrder m T ∧ T ≤ m ∧
      (∀ n : Nat, tapeWalk n x ≠ one) ∧
      tapeWalk (a + T) x = tapeWalk a x ∧
      (∀ j, 0 < j → j < T → tapeWalk (a + j) x ≠ tapeWalk a x) ∧
      (∀ k : Nat, tapeWalk (a + k * T) x = tapeWalk a x) := by
  have hspec := decomposeTwo_spec x.denominator (denominatorPositive x)
  unfold decideAutonomousTape
  dsimp only
  cases hm1 : (decomposeTwo x.denominator).2 == 1 with
  | true =>
    have heq1 : (decomposeTwo x.denominator).2 = 1 := Nat.eq_of_beq_eq_true hm1
    have hd : x.denominator = 2 ^ (decomposeTwo x.denominator).1 := by
      have h := hspec.2.2
      rw [heq1, Nat.mul_one] at h
      exact h
    have hdy := dyadic_halts_at_one x (decomposeTwo x.denominator).1 hd
    exact ⟨hd, hdy.1, hdy.2.1, hdy.2.2⟩
  | false =>
    have hne1 : (decomposeTwo x.denominator).2 ≠ 1 := by
      intro h
      rw [h] at hm1
      cases hm1
    have hm_gt1 : 1 < (decomposeTwo x.denominator).2 :=
      Nat.lt_of_le_of_ne hspec.1 (fun h => hne1 h.symm)
    obtain ⟨T, hfind, hord, hTle⟩ := firstOrderExists (decomposeTwo x.denominator).2 hspec.1 hspec.2.1
    rw [hfind]
    dsimp only
    have hnh := nonDyadic_never_halts_at_one x (decomposeTwo x.denominator).1
      (decomposeTwo x.denominator).2 hm_gt1 hspec.2.1 hspec.2.2
    have hper := nonDyadic_exact_periodic_orbit x (decomposeTwo x.denominator).1
      (decomposeTwo x.denominator).2 T hm_gt1 hspec.2.1 hspec.2.2 hord
    exact ⟨hm_gt1, hspec.2.1, hspec.2.2, hord, hTle, hnh, hper.1, hper.2.1, hper.2.2⟩

/-- Concrete machine-checked autonomous halting verdicts (0 axioms, `rfl`). -/
theorem verdict_5_8 :
    decideAutonomousTape (normalizePart 5 8 (by decide) (by decide)) = .haltsAtOne 3 := rfl

theorem verdict_111_128 :
    decideAutonomousTape (normalizePart 111 128 (by decide) (by decide)) = .haltsAtOne 7 := rfl

theorem verdict_1_3 :
    decideAutonomousTape (normalizePart 1 3 (by decide) (by decide)) = .periodicOrbit 0 3 2 := rfl

theorem verdict_3_20 :
    decideAutonomousTape (normalizePart 3 20 (by decide) (by decide)) = .periodicOrbit 2 5 4 := rfl

theorem verdict_13_80 :
    decideAutonomousTape (normalizePart 13 80 (by decide) (by decide)) = .periodicOrbit 4 5 4 := rfl

theorem verdict_5_7 :
    decideAutonomousTape (normalizePart 5 7 (by decide) (by decide)) = .periodicOrbit 0 7 3 := rfl

/-! ### 4. Multi-State Reversible SFT Turing Machine & Certified Halt / Loop Decider -/

set_option genInjectivity false in
inductive TMMove where
  | moveLeft
  | moveRight
  | haltAccept
  | haltReject

set_option genInjectivity false in
structure TMRule where
  curState : Nat
  readBit : Bool
  nextState : Nat
  writeBit : Bool
  move : TMMove

set_option genInjectivity false in
structure SFTTuringMachine where
  rules : List TMRule

set_option genInjectivity false in
structure TMConfig where
  state : Nat
  tape : TapeReg

theorem TMConfig.mk.inj {s1 t1 s2 t2} (h : TMConfig.mk s1 t1 = TMConfig.mk s2 t2) :
    s1 = s2 ∧ t1 = t2 := by
  cases h; exact ⟨rfl, rfl⟩

def tmConfigBeq (a b : TMConfig) : Bool :=
  (a.state == b.state) && partBeq a.tape.left b.tape.left && partBeq a.tape.right b.tape.right

theorem tmConfigBeq_iff (a b : TMConfig) : tmConfigBeq a b = true ↔ a = b := by
  cases a with
  | mk sa ta =>
    cases ta with
    | mk la ra =>
      cases b with
      | mk sb tb =>
        cases tb with
        | mk lb rb =>
          unfold tmConfigBeq
          dsimp only
          constructor
          · intro h
            cases hs : (sa == sb) with
            | false => rw [hs] at h; cases h
            | true =>
              rw [hs] at h
              cases hl : partBeq la lb with
              | false => rw [hl] at h; cases h
              | true =>
                rw [hl] at h
                have es := Nat.eq_of_beq_eq_true hs
                have el := (partBeq_iff la lb).mp hl
                have er := (partBeq_iff ra rb).mp h
                rw [es, el, er]
          · intro h
            cases h
            have hs : (sa == sa) = true := natBeqSelf sa
            have hl : partBeq la la = true := (partBeq_iff la la).mpr rfl
            have hr : partBeq ra ra = true := (partBeq_iff ra ra).mpr rfl
            rw [hs, hl, hr]; rfl

def boolBeqLocal : Bool → Bool → Bool
  | false, false => true
  | true, true => true
  | false, true => false
  | true, false => false

def lookupTMRule (st : Nat) (b : Bool) : List TMRule → Option TMRule
  | [] => none
  | r :: rs =>
    if (r.curState == st) && boolBeqLocal r.readBit b then
      some r
    else
      lookupTMRule st b rs

set_option genInjectivity false in
inductive TMStepRes where
  | stepped : TMConfig → TMStepRes
  | accepted : TMConfig → TMStepRes
  | rejected : TMConfig → TMStepRes

/-- Single deterministic step of an SFT Turing machine on its two-fraction reversible tape `(L, R)`. -/
def tmStep (m : SFTTuringMachine) (cfg : TMConfig) : TMStepRes :=
  let b := readHead cfg.tape
  match lookupTMRule cfg.state b m.rules with
  | none => .rejected cfg
  | some rule =>
    let written := writeHead cfg.tape rule.writeBit
    match rule.move with
    | .moveLeft => .stepped ⟨rule.nextState, stepLeft written⟩
    | .moveRight => .stepped ⟨rule.nextState, stepRight written⟩
    | .haltAccept => .accepted ⟨rule.nextState, written⟩
    | .haltReject => .rejected ⟨rule.nextState, written⟩

/-- Deterministic `n`-step execution of `SFTTuringMachine`. -/
def tmStepN (m : SFTTuringMachine) : Nat → TMConfig → TMStepRes
  | 0, cfg => .stepped cfg
  | n + 1, cfg =>
    match tmStep m cfg with
    | .stepped next => tmStepN m n next
    | .accepted fin => .accepted fin
    | .rejected fin => .rejected fin

theorem tmStepN_add (m : SFTTuringMachine) (a b : Nat) (cfg mid : TMConfig)
    (ha : tmStepN m a cfg = .stepped mid) :
    tmStepN m (a + b) cfg = tmStepN m b mid := by
  induction a generalizing cfg with
  | zero =>
    rw [Nat.zero_add]
    change TMStepRes.stepped cfg = TMStepRes.stepped mid at ha
    cases ha
    rfl
  | succ a ih =>
    rw [Nat.succ_add]
    change (match tmStep m cfg with
      | .stepped next => tmStepN m (a + b) next
      | .accepted fin => .accepted fin
      | .rejected fin => .rejected fin) = tmStepN m b mid
    change (match tmStep m cfg with
      | .stepped next => tmStepN m a next
      | .accepted fin => .accepted fin
      | .rejected fin => .rejected fin) = .stepped mid at ha
    cases hs : tmStep m cfg with
    | stepped nxt =>
      rw [hs] at ha
      exact ih nxt ha
    | accepted fin => rw [hs] at ha; cases ha
    | rejected fin => rw [hs] at ha; cases ha

/-- **Theorem (Certified Cycle Perpetuity)**:
    If a deterministic SFT Turing machine returns to configuration `cfg` after `period > 0`
    steps, then it repeats `cfg` at every multiple `k * period` and NEVER halts (accept or reject)
    at ANY future step `t : Nat`. -/
theorem tm_repeat_multiples (m : SFTTuringMachine) (period : Nat) (cfg : TMConfig)
    (hloop : tmStepN m period cfg = .stepped cfg) :
    ∀ k : Nat, tmStepN m (k * period) cfg = .stepped cfg := by
  intro k
  induction k with
  | zero =>
    rw [Nat.zero_mul]; rfl
  | succ k ih =>
    rw [Nat.succ_mul]
    exact (tmStepN_add m (k * period) period cfg cfg ih).trans hloop

theorem tm_stepN_prefix_stepped (m : SFTTuringMachine) (a b : Nat) (cfg fin : TMConfig)
    (h : tmStepN m (a + b) cfg = .stepped fin) :
    ∃ mid, tmStepN m a cfg = .stepped mid := by
  induction a generalizing cfg with
  | zero => exact ⟨cfg, rfl⟩
  | succ a ih =>
    rw [Nat.succ_add] at h
    unfold tmStepN at h
    cases hs : tmStep m cfg with
    | stepped nxt =>
      rw [hs] at h
      obtain ⟨mid, hmid⟩ := ih nxt h
      exact ⟨mid, by unfold tmStepN; rw [hs]; exact hmid⟩
    | accepted f => rw [hs] at h; cases h
    | rejected f => rw [hs] at h; cases h

theorem tm_repeat_never_halts (m : SFTTuringMachine) (period : Nat) (cfg : TMConfig)
    (hpos : 0 < period) (hloop : tmStepN m period cfg = .stepped cfg) :
    ∀ t : Nat, ∃ next, tmStepN m t cfg = .stepped next := by
  intro t
  have hle : t ≤ (t + 1) * period := by
    have h1 : t + 1 ≤ (t + 1) * period := by
      calc
        t + 1 = (t + 1) * 1 := (Nat.mul_one _).symm
        _ ≤ (t + 1) * period := Nat.mul_le_mul_left (t + 1) hpos
    exact Nat.le_trans (Nat.le_succ t) h1
  have hsplit : t + ((t + 1) * period - t) = (t + 1) * period :=
    (Nat.add_comm t _).trans (subtractAdd ((t + 1) * period) t hle)
  have hbig : tmStepN m (t + ((t + 1) * period - t)) cfg = .stepped cfg := by
    rw [hsplit]
    exact tm_repeat_multiples m period cfg hloop (t + 1)
  exact tm_stepN_prefix_stepped m t ((t + 1) * period - t) cfg cfg hbig

-- Certified execution outcome for an SFT Turing machine.
set_option genInjectivity false in
inductive TMOutcome where
  | haltedAccept : (steps : Nat) → (final : TMConfig) → TMOutcome
  | haltedReject : (steps : Nat) → (final : TMConfig) → TMOutcome
  | certifiedLoop : (entry : Nat) → (period : Nat) → (repeated : TMConfig) → TMOutcome
  | budgetReached : (steps : Nat) → (last : TMConfig) → TMOutcome

/-- Search visited history `[(stepIdx, cfg), ...]` for an exact configuration repeat. -/
def findVisited (cfg : TMConfig) : List (Nat × TMConfig) → Option Nat
  | [] => none
  | (idx, prev) :: rest =>
    if tmConfigBeq prev cfg then some idx else findVisited cfg rest

theorem findVisited_sound (cfg : TMConfig) (hist : List (Nat × TMConfig)) (idx : Nat)
    (h : findVisited cfg hist = some idx) :
    (idx, cfg) ∈ hist := by
  induction hist with
  | nil => cases h
  | cons hd rest ih =>
    cases hd with
    | mk i prev =>
      unfold findVisited at h
      cases hb : tmConfigBeq prev cfg with
      | true =>
        rw [hb] at h
        have hi : i = idx := Option.some.inj h
        have hc : prev = cfg := (tmConfigBeq_iff prev cfg).mp hb
        rw [hi, hc]
        exact List.Mem.head rest
      | false =>
        rw [hb] at h
        exact List.Mem.tail (i, prev) (ih h)

/-- Certified Turing-machine decider tracking visited `(step, config)` pairs. -/
def tmRunCertifiedAux (m : SFTTuringMachine) :
    Nat → Nat → TMConfig → List (Nat × TMConfig) → TMOutcome
  | 0, stepNum, cur, _ => .budgetReached stepNum cur
  | fuel + 1, stepNum, cur, hist =>
    match tmStep m cur with
    | .accepted fin => .haltedAccept (stepNum + 1) fin
    | .rejected fin => .haltedReject (stepNum + 1) fin
    | .stepped next =>
      let nextStep := stepNum + 1
      match findVisited next hist with
      | some entry => .certifiedLoop entry (nextStep - entry) next
      | none => tmRunCertifiedAux m fuel nextStep next ((nextStep, next) :: hist)

def tmRunCertified (m : SFTTuringMachine) (budget : Nat) (init : TMConfig) : TMOutcome :=
  tmRunCertifiedAux m budget 0 init [(0, init)]

private def HistSound (m : SFTTuringMachine) (init : TMConfig) (stepNum : Nat)
    (hist : List (Nat × TMConfig)) : Prop :=
  ∀ i c, (i, c) ∈ hist → i ≤ stepNum ∧ tmStepN m i init = .stepped c

private theorem tmStepN_succ_right (m : SFTTuringMachine) (n : Nat) (init cur : TMConfig)
    (hn : tmStepN m n init = .stepped cur) :
    tmStepN m (n + 1) init = tmStep m cur := by
  have h := tmStepN_add m n 1 init cur hn
  rw [h]
  unfold tmStepN
  cases tmStep m cur with
  | stepped nxt => rfl
  | accepted fin => rfl
  | rejected fin => rfl

private theorem tmStepN_step_unique (m : SFTTuringMachine) (a b : Nat) (init ca cb : TMConfig)
    (ha : tmStepN m a init = .stepped ca) (hb : tmStepN m (a + b) init = .stepped cb) :
    tmStepN m b ca = .stepped cb := by
  rw [tmStepN_add m a b init ca ha] at hb
  exact hb

private theorem tmRunCertifiedAux_sound (m : SFTTuringMachine) (fuel : Nat) :
    ∀ (stepNum : Nat) (cur : TMConfig) (init : TMConfig) (hist : List (Nat × TMConfig)),
      tmStepN m stepNum init = .stepped cur →
      HistSound m init stepNum hist →
      match tmRunCertifiedAux m fuel stepNum cur hist with
      | .haltedAccept n fin => tmStepN m n init = .accepted fin
      | .haltedReject n fin => tmStepN m n init = .rejected fin
      | .certifiedLoop entry period rep =>
        0 < period ∧
        tmStepN m entry init = .stepped rep ∧
        tmStepN m period rep = .stepped rep ∧
        (∀ k : Nat, tmStepN m (entry + k * period) init = .stepped rep) ∧
        (∀ t : Nat, ∀ fin : TMConfig,
          tmStepN m t init ≠ .accepted fin ∧ tmStepN m t init ≠ .rejected fin)
      | .budgetReached n last => tmStepN m n init = .stepped last := by
  induction fuel with
  | zero =>
    intro stepNum cur init hist hcur _
    exact hcur
  | succ fuel ih =>
    intro stepNum cur init hist hcur hhist
    unfold tmRunCertifiedAux
    cases hs : tmStep m cur with
    | accepted fin =>
      dsimp only
      exact (tmStepN_succ_right m stepNum init cur hcur).trans hs
    | rejected fin =>
      dsimp only
      exact (tmStepN_succ_right m stepNum init cur hcur).trans hs
    | stepped next =>
      dsimp only
      have hnext : tmStepN m (stepNum + 1) init = .stepped next :=
        (tmStepN_succ_right m stepNum init cur hcur).trans hs
      cases hf : findVisited next hist with
      | some entry =>
        dsimp only
        have hmem : (entry, next) ∈ hist := findVisited_sound next hist entry hf
        have hentry_info := hhist entry next hmem
        have hentry_le : entry ≤ stepNum := hentry_info.1
        have hentry_lt : entry < stepNum + 1 := Nat.lt_succ_of_le hentry_le
        have hper_pos : 0 < (stepNum + 1) - entry :=
          SFT.Foundation.ExactCast.subtractPositive (stepNum + 1) entry hentry_lt
        have hsplit : entry + ((stepNum + 1) - entry) = stepNum + 1 :=
          (Nat.add_comm entry _).trans (subtractAdd (stepNum + 1) entry (Nat.le_of_lt hentry_lt))
        have hloop : tmStepN m ((stepNum + 1) - entry) next = .stepped next :=
          tmStepN_step_unique m entry ((stepNum + 1) - entry) init next next
            hentry_info.2 (by rw [hsplit]; exact hnext)
        have hmult : ∀ k : Nat, tmStepN m (entry + k * ((stepNum + 1) - entry)) init = .stepped next := by
          intro k
          rw [tmStepN_add m entry (k * ((stepNum + 1) - entry)) init next hentry_info.2]
          exact tm_repeat_multiples m ((stepNum + 1) - entry) next hloop k
        have hnever : ∀ t : Nat, ∀ fin : TMConfig,
            tmStepN m t init ≠ .accepted fin ∧ tmStepN m t init ≠ .rejected fin := by
          intro t fin
          cases Nat.lt_or_ge t entry with
          | inl hlt =>
            have hsp : t + (entry - t) = entry :=
              (Nat.add_comm t _).trans (subtractAdd entry t (Nat.le_of_lt hlt))
            obtain ⟨mid, hmid⟩ := tm_stepN_prefix_stepped m t (entry - t) init next
              (by rw [hsp]; exact hentry_info.2)
            rw [hmid]
            exact ⟨(fun h => by cases h), (fun h => by cases h)⟩
          | inr hge =>
            have hsp : entry + (t - entry) = t :=
              (Nat.add_comm entry _).trans (subtractAdd t entry hge)
            obtain ⟨mid, hmid⟩ := tm_repeat_never_halts m ((stepNum + 1) - entry) next hper_pos hloop (t - entry)
            have ht_eq : tmStepN m t init = .stepped mid := by
              rw [← hsp]
              exact (tmStepN_add m entry (t - entry) init next hentry_info.2).trans hmid
            rw [ht_eq]
            exact ⟨(fun h => by cases h), (fun h => by cases h)⟩
        exact ⟨hper_pos, hentry_info.2, hloop, hmult, hnever⟩
      | none =>
        dsimp only
        apply ih (stepNum + 1) next init ((stepNum + 1, next) :: hist) hnext
        intro i c hm
        cases hm with
        | head => exact ⟨Nat.le_refl _, hnext⟩
        | tail _ hm' =>
          have h0 := hhist i c hm'
          exact ⟨Nat.le_trans h0.1 (Nat.le_succ _), h0.2⟩

/-- **Headline Theorem (Universal Soundness of Certified SFT Turing-Machine Decider)**:
    - `haltedAccept` / `haltedReject` certifies an exact terminating run.
    - `certifiedLoop entry period rep` certifies a **true perpetual infinite loop**:
      the machine repeats `rep` at every `entry + k * period` and **NEVER halts at ANY `t : Nat`**. -/
theorem tmRunCertified_sound (m : SFTTuringMachine) (budget : Nat) (init : TMConfig) :
    match tmRunCertified m budget init with
    | .haltedAccept n fin => tmStepN m n init = .accepted fin
    | .haltedReject n fin => tmStepN m n init = .rejected fin
    | .certifiedLoop entry period rep =>
      0 < period ∧
      tmStepN m entry init = .stepped rep ∧
      tmStepN m period rep = .stepped rep ∧
      (∀ k : Nat, tmStepN m (entry + k * period) init = .stepped rep) ∧
      (∀ t : Nat, ∀ fin : TMConfig,
        tmStepN m t init ≠ .accepted fin ∧ tmStepN m t init ≠ .rejected fin)
    | .budgetReached n last => tmStepN m n init = .stepped last :=
  tmRunCertifiedAux_sound m budget 0 init init [(0, init)] rfl (by
    intro i c hm
    cases hm with
    | head => exact ⟨Nat.le_refl 0, rfl⟩
    | tail _ h => cases h)

/-! ### 5. Concrete Machine-Checked SFT Turing Machine Witnesses -/

/-- Machine 1: Reversible Binary Incrementer (LSB-first at head).
    Flips leading `1`s to `0` moving right; flips first `0` to `1` and HALTS ACCEPT. -/
def tmIncrementer : SFTTuringMachine :=
  ⟨[ ⟨1, true,  1, false, .moveRight⟩,
     ⟨1, false, 2, true,  .haltAccept⟩ ]⟩

/-- Machine 2: Even-Ones 2-Bit Recognizer (reads 2 cells, accepts iff even parity of `1`s). -/
def tmParity2 : SFTTuringMachine :=
  ⟨[ ⟨1, false, 2, false, .moveRight⟩,
     ⟨1, true,  3, true,  .moveRight⟩,
     ⟨2, false, 4, false, .haltAccept⟩,
     ⟨2, true,  5, true,  .haltReject⟩,
     ⟨3, false, 5, false, .haltReject⟩,
     ⟨3, true,  4, true,  .haltAccept⟩ ]⟩

/-- Machine 3: Autonomous 2-State Perpetual Oscillator on Reversible Tape.
    State 1 flips head `1 -> 0` and moves right to State 2;
    State 2 flips head `1 -> 0` and moves left to State 1 (or vice versa),
    cycling deterministically forever without halting. -/
def tmOscillator : SFTTuringMachine :=
  ⟨[ ⟨1, false, 2, true,  .moveRight⟩,
     ⟨1, true,  2, true,  .moveRight⟩,
     ⟨2, false, 1, false, .moveLeft⟩,
     ⟨2, true,  1, false, .moveLeft⟩ ]⟩

/-- Machine 1 witness: incrementing `[1, 1, 0]` (`tapeEncode [true, true, false] = 7/8`) halts
    ACCEPT in 3 steps with exact reversible tape. -/
theorem tmIncrementer_halts_verified :
    ∃ fin, tmRunCertified tmIncrementer 20 ⟨1, ⟨one, tapeEncode [true, true, false]⟩⟩ =
      .haltedAccept 3 fin :=
  ⟨⟨2, ⟨pushLeft (pushLeft one false) false, tapeUndo (foldPart (foldPart (foldPart (tapeEncode [true, true, false])))) true⟩⟩, rfl⟩

/-- Machine 2 witnesses: `[1, 1]` accepts in 2 steps; `[1, 0]` rejects in 2 steps. -/
theorem tmParity2_accept_verified :
    ∃ fin, tmRunCertified tmParity2 10 ⟨1, ⟨one, tapeEncode [true, true]⟩⟩ =
      .haltedAccept 2 fin :=
  ⟨⟨4, ⟨pushLeft one true, tapeUndo (foldPart (foldPart (tapeEncode [true, true]))) true⟩⟩, rfl⟩

theorem tmParity2_reject_verified :
    ∃ fin, tmRunCertified tmParity2 10 ⟨1, ⟨one, tapeEncode [true, false]⟩⟩ =
      .haltedReject 2 fin :=
  ⟨⟨5, ⟨pushLeft one true, tapeUndo (foldPart (foldPart (tapeEncode [true, false]))) false⟩⟩, rfl⟩

/-- Machine 3 witness: `tmOscillator` enters a certified period-2 loop at entry step 2,
    and therefore PROVABLY NEVER HALTS at any future step `t : Nat`! -/
theorem tmOscillator_loop_certified :
    ∃ rep, tmRunCertified tmOscillator 20 ⟨1, emptyTape⟩ = .certifiedLoop 2 2 rep :=
  ⟨⟨1, ⟨one, normalizePart 3 4 (by decide) (by decide)⟩⟩, rfl⟩

theorem tmOscillator_never_halts :
    ∀ (t : Nat) (fin : TMConfig),
      tmStepN tmOscillator t ⟨1, emptyTape⟩ ≠ .accepted fin ∧
      tmStepN tmOscillator t ⟨1, emptyTape⟩ ≠ .rejected fin := by
  have hs := tmRunCertified_sound tmOscillator 20 ⟨1, emptyTape⟩
  obtain ⟨rep, hrep⟩ := tmOscillator_loop_certified
  rw [hrep] at hs
  exact hs.2.2.2.2

/-! ### 6. Unified SFT Halting Problem Reconciliation Theorem -/

/-- **Headline Theorem (Unified SFT Halting Reconciliation — Zero Axioms)**:
    Simultaneously proves:
    1. Every autonomous SFT Fold tape `x ∈ (0, 1]` is 100% constructively decided
       (`decideAutonomousTape_sound_complete`);
    2. Every certified cycle in a reversible multi-state SFT Turing machine is proved
       perpetually non-halting for all `t : Nat` (`tmRunCertified_sound`);
    3. Every total internal self-negating predictor over an unbounded self-referential registry
       is constructively excluded (`SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded`,
       `SFT-COMP-CBL-HALTING-001`). -/
theorem sft_halting_reconciliation :
    (∀ x : Part,
      match decideAutonomousTape x with
      | .haltsAtOne a => tapeWalk a x = one ∧ (∀ k, k < a → tapeWalk k x ≠ one)
      | .periodicOrbit a m T =>
        1 < m ∧ FirstBinaryOrder m T ∧ (∀ n, tapeWalk n x ≠ one) ∧
          tapeWalk (a + T) x = tapeWalk a x) ∧
    (∀ (t : Nat) (fin : TMConfig),
      tmStepN tmOscillator t ⟨1, emptyTape⟩ ≠ .accepted fin ∧
      tmStepN tmOscillator t ⟨1, emptyTape⟩ ≠ .rejected fin) ∧
    (∀ (registry : List (String × SFT.Computation.StateTransition.System))
       (decoder : SFT.InformationScience.EncodingDecoder.Decoder)
       (predictor : SFT.InformationScience.EncodingClasses.Codeword → Except String String),
      (∃ code name,
        SFT.InformationScience.EncodingDecoder.decode code decoder = .ok name ∧
        ∀ answer, predictor code = .ok answer →
          ∃ system, SFT.InformationScience.EncodingMaps.lookupFirst registry name = some system ∧
            SFT.Computation.HaltingBoundary.ComplementRecord answer system) →
      (∀ code name,
        SFT.InformationScience.EncodingDecoder.decode code decoder = .ok name →
        ∃ answer, SFT.Computation.HaltingBoundary.Verdict answer ∧ predictor code = .ok answer) →
      (∀ code name system answer,
        SFT.InformationScience.EncodingDecoder.decode code decoder = .ok name →
        SFT.InformationScience.EncodingMaps.lookupFirst registry name = some system →
        predictor code = .ok answer →
        SFT.Computation.HaltingBoundary.Correct answer system "held") →
      False) := by
  refine ⟨?_, tmOscillator_never_halts, ?_⟩
  · intro x
    have h := decideAutonomousTape_sound_complete x
    cases hd : decideAutonomousTape x with
    | haltsAtOne a =>
      rw [hd] at h
      exact ⟨h.2.1, h.2.2.1⟩
    | periodicOrbit a m T =>
      rw [hd] at h
      exact ⟨h.1, h.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1⟩
  · intro registry decoder predictor hself htot hcorr
    exact SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded
      registry decoder predictor hself htot hcorr

end SFT.Applications.FoldProse.AutonomousTape
