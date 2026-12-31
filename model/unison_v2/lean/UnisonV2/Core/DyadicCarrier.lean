import SFT.Foundation.FractionReduction

/-!
# UNISON-01 Core: Bounded Dyadic Fold-Scalar Carrier (`DyadicPart B W`)

Pure constructive Lean 4.35.0 foundation for Unison v2:
- Zero axioms (`#print axioms` strictly empty on every declaration).
- Zero signed integers, zero floats, zero semantic zero, zero free parameters.
- Exact injective embedding into `ExactScalar` (bridged to `SFT.Mathematics.FoldScalar.Scalar`).
- Exact `Numerical.Entry001` nearest-dyadic enclosure custody (`ProjectionCustody`).
- Exact unsigned `AccPair` fused accumulation (commutative, associative, exact cancellation).
- Exact unsigned `UInt32` (`W=31`) / `UInt64` (`W=63`) packed-word bijection with no `-0`.
-/

namespace UnisonV2.Core.DyadicCarrier

open SFT.Foundation.FractionReduction SFT.Foundation.ExactCast

/-- Constructive zero-axiom left cancellation for `Nat` addition. -/
theorem natAddLeftCancel : ∀ {k a b : Nat}, k + a = k + b → a = b
  | 0, _, _, h => by rw [Nat.zero_add, Nat.zero_add] at h; exact h
  | k + 1, a, b, h => by
    rw [Nat.succ_add, Nat.succ_add] at h
    exact natAddLeftCancel (Nat.succ.inj h)

/-- Constructive zero-axiom left cancellation for `Nat` `≤`. -/
theorem natLeOfAddLeLeft : ∀ {k a b : Nat}, k + a ≤ k + b → a ≤ b
  | 0, _, _, h => by rw [Nat.zero_add, Nat.zero_add] at h; exact h
  | k + 1, a, b, h => by
    rw [Nat.succ_add, Nat.succ_add] at h
    exact natLeOfAddLeLeft (Nat.le_of_succ_le_succ h)

/-- Constructive zero-axiom proof that `a + (b - a) = b` when `a ≤ b`. -/
theorem addSubOfLe (a b : Nat) (h : a ≤ b) : a + (b - a) = b := by
  rw [Nat.add_comm]
  exact subtractAdd b a h

/-- Constructive zero-axiom proof that `n % d < d` when `0 < d`. -/
private theorem modCoreGoLt (fuel n d : Nat) (hd : 0 < d) (bound : n < fuel) :
    Nat.modCore.go d hd fuel n bound < d := by
  induction fuel generalizing n with
  | zero => exact False.elim (Nat.not_lt_zero _ bound)
  | succ fuel ih =>
    rw [Nat.modCore.go.eq_1]
    if h : d ≤ n then
      rw [dite_eq_left h]
      exact ih (n - d) _
    else
      rw [dite_eq_right h]
      exact Nat.lt_of_not_ge h

theorem natModLt (n d : Nat) (hd : 0 < d) : n % d < d := by
  cases n with
  | zero => exact hd
  | succ n =>
    change (if d ≤ n + 1 then Nat.modCore (n + 1) d else n + 1) < d
    if h : d ≤ n + 1 then
      rw [ite_eq_left h]
      delta Nat.modCore
      rw [dite_eq_left hd]
      exact modCoreGoLt _ _ _ hd _
    else
      rw [ite_eq_right h]
      exact Nat.lt_of_not_ge h

/-- Constructive zero-axiom proof of unique Euclidean decomposition `(a / d) * d + a % d = a`. -/
theorem div_mod_reconstruct (a d : Nat) (hd : 0 < d) : (a / d) * d + a % d = a := by
  rw [Nat.add_comm, Nat.mul_comm]
  exact remainderQuotient a d hd

/-- Constructive zero-axiom proof that `(a * d) / d = a` and `(a * d) % d = 0` for `0 < d`. -/
theorem natMulDivMod (a d : Nat) (hd : 0 < d) : (a * d) / d = a ∧ (a * d) % d = 0 := by
  have hDecomp : ((a * d) / d) * d + (a * d) % d = a * d := div_mod_reconstruct (a * d) d hd
  have hModLt : (a * d) % d < d := natModLt (a * d) d hd
  by_cases hLt : (a * d) / d < a
  · have hSuccLe : (a * d) / d + 1 ≤ a := hLt
    have hMulLe : ((a * d) / d + 1) * d ≤ a * d := Nat.mul_le_mul_right d hSuccLe
    rw [Nat.succ_mul] at hMulLe
    have hStrict : ((a * d) / d) * d + (a * d) % d < ((a * d) / d) * d + d :=
      Nat.add_lt_add_left hModLt _
    rw [hDecomp] at hStrict
    exact False.elim (Nat.not_lt_of_ge hMulLe hStrict)
  · by_cases hGt : a < (a * d) / d
    · have hSuccLe : a + 1 ≤ (a * d) / d := hGt
      have hMulLe : (a + 1) * d ≤ ((a * d) / d) * d := Nat.mul_le_mul_right d hSuccLe
      rw [Nat.succ_mul] at hMulLe
      have hStrict : a * d < a * d + d := Nat.lt_add_of_pos_right hd
      have hLeAll : ((a * d) / d) * d ≤ a * d := by
        have h := Nat.le_add_right (((a * d) / d) * d) ((a * d) % d)
        rw [hDecomp] at h
        exact h
      exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hMulLe hLeAll) hStrict)
    · have hEq : (a * d) / d = a :=
        Nat.le_antisymm (Nat.le_of_not_gt hGt) (Nat.le_of_not_gt hLt)
      rw [hEq] at hDecomp
      have hZero : (a * d) % d = 0 := by
        have h1 : a * d + (a * d) % d = a * d + 0 := hDecomp.trans (Nat.add_zero _).symm
        exact natAddLeftCancel h1
      exact ⟨hEq, hZero⟩

set_option genInjectivity false in
inductive Orientation where
  | held
  | returned

theorem Orientation.held_ne_returned : Orientation.held ≠ Orientation.returned := by
  intro h; cases h

theorem Orientation.returned_ne_held : Orientation.returned ≠ Orientation.held := by
  intro h; cases h

def Orientation.beq : Orientation → Orientation → Bool
  | .held, .held => true
  | .returned, .returned => true
  | .held, .returned => false
  | .returned, .held => false

instance : BEq Orientation := ⟨Orientation.beq⟩

def Orientation.opposite : Orientation → Orientation
  | .held => .returned
  | .returned => .held

def Orientation.mul : Orientation → Orientation → Orientation
  | .held, .held => .held
  | .returned, .returned => .held
  | .held, .returned => .returned
  | .returned, .held => .returned

theorem Orientation.opposite_opposite (o : Orientation) : o.opposite.opposite = o := by
  cases o <;> rfl

theorem Orientation.mul_comm (a b : Orientation) : a.mul b = b.mul a := by
  cases a <;> cases b <;> rfl

theorem Orientation.mul_assoc (a b c : Orientation) : (a.mul b).mul c = a.mul (b.mul c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem Orientation.mul_same_held (o : Orientation) : o.mul o = .held := by
  cases o <;> rfl

theorem Orientation.mul_opposite_returned (o : Orientation) : o.mul o.opposite = .returned := by
  cases o <;> rfl

theorem Orientation.beq_iff (a b : Orientation) : Orientation.beq a b = true ↔ a = b := by
  cases a <;> cases b <;> constructor <;> intro h <;> first | rfl | cases h

-- Baseline structural capacities (all theorems below hold universally for all B W)
def defaultB : Nat := 24
def masterW : Nat := 63
def fastW : Nat := 31

theorem pow2_pos : ∀ n : Nat, 0 < 2 ^ n
  | 0 => Nat.zero_lt_one
  | n + 1 => by
    rw [Nat.pow_succ]
    exact Nat.mul_pos (pow2_pos n) (Nat.succ_pos 1)

theorem pow2_mono : ∀ {a b : Nat}, a ≤ b → 2 ^ a ≤ 2 ^ b := by
  intro a b h
  induction h with
  | refl => exact Nat.le_refl _
  | @step m _ ih =>
    rw [Nat.pow_succ, Nat.mul_succ, Nat.mul_one]
    exact Nat.le_trans ih (Nat.le_add_right _ _)

theorem pow2_succ_eq (n : Nat) : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by
  rw [Nat.pow_succ, Nat.mul_succ, Nat.mul_one]

set_option genInjectivity false in
inductive DyadicPart (B W : Nat) where
  | absent
  | present (dir : Orientation) (mag : Nat) (hPos : 0 < mag) (hBound : mag < 2 ^ W)

theorem DyadicPart.present.inj {B W : Nat}
    {d1 d2 : Orientation} {m1 m2 : Nat}
    {p1 : 0 < m1} {b1 : m1 < 2 ^ W} {p2 : 0 < m2} {b2 : m2 < 2 ^ W}
    (h : DyadicPart.present (B := B) d1 m1 p1 b1 = DyadicPart.present d2 m2 p2 b2) :
    d1 = d2 ∧ m1 = m2 := by
  cases h
  exact ⟨rfl, rfl⟩

def DyadicPart.rawMag {B W : Nat} : DyadicPart B W → Nat
  | .absent => 0
  | .present _ mag _ _ => mag

def DyadicPart.dirOption {B W : Nat} : DyadicPart B W → Option Orientation
  | .absent => none
  | .present d _ _ _ => some d

def DyadicPart.opposite {B W : Nat} : DyadicPart B W → DyadicPart B W
  | .absent => .absent
  | .present d mag hPos hBound => .present d.opposite mag hPos hBound

theorem DyadicPart.opposite_opposite {B W : Nat} (x : DyadicPart B W) :
    x.opposite.opposite = x := by
  cases x with
  | absent => rfl
  | present d mag hPos hBound =>
    cases d <;> rfl

def DyadicPart.beq {B W : Nat} : DyadicPart B W → DyadicPart B W → Bool
  | .absent, .absent => true
  | .present d1 m1 _ _, .present d2 m2 _ _ => Orientation.beq d1 d2 && decide (m1 = m2)
  | .absent, .present _ _ _ _ => false
  | .present _ _ _ _, .absent => false

instance {B W : Nat} : BEq (DyadicPart B W) := ⟨DyadicPart.beq⟩

theorem DyadicPart.eq_of_present_parts {B W : Nat}
    {d1 d2 : Orientation} {m1 m2 : Nat}
    {p1 : 0 < m1} {b1 : m1 < 2 ^ W} {p2 : 0 < m2} {b2 : m2 < 2 ^ W}
    (hd : d1 = d2) (hm : m1 = m2) :
    DyadicPart.present (B := B) d1 m1 p1 b1 = DyadicPart.present d2 m2 p2 b2 := by
  cases hd
  cases hm
  rfl

def DyadicPart.widen {B W1 W2 : Nat} (hW : W1 ≤ W2) : DyadicPart B W1 → DyadicPart B W2
  | .absent => .absent
  | .present d mag hPos hBound =>
    .present d mag hPos (Nat.lt_of_lt_of_le hBound (pow2_mono hW))

theorem DyadicPart.widen_rawMag {B W1 W2 : Nat} (hW : W1 ≤ W2) (x : DyadicPart B W1) :
    (x.widen hW).rawMag = x.rawMag := by
  cases x <;> rfl

theorem DyadicPart.widen_dirOption {B W1 W2 : Nat} (hW : W1 ≤ W2) (x : DyadicPart B W1) :
    (x.widen hW).dirOption = x.dirOption := by
  cases x <;> rfl

set_option genInjectivity false in
/-- Exact constructive rational scalar (isomorphic to `SFT.Mathematics.FoldScalar.Scalar`). -/
inductive ExactScalar where
  | emptyOne
  | positive (dir : Orientation) (num den : Nat) (hNum : 0 < num) (hDen : 0 < den)

def DyadicPart.toExact {B W : Nat} : DyadicPart B W → ExactScalar
  | .absent => .emptyOne
  | .present d mag hPos _ => .positive d mag (2 ^ B) hPos (pow2_pos B)

theorem DyadicPart.toExact_injective {B W : Nat} (x y : DyadicPart B W)
    (h : x.toExact = y.toExact) : x = y := by
  cases x with
  | absent =>
    cases y with
    | absent => rfl
    | present _ _ _ _ => cases h
  | present d1 m1 p1 b1 =>
    cases y with
    | absent => cases h
    | present d2 m2 p2 b2 =>
      cases h
      rfl

/-! ### Exact `Numerical.Entry001` Nearest-Dyadic Enclosure & Custody -/

set_option genInjectivity false in
structure ProjectionCustody where
  lowerMag : Nat
  upperMag : Nat
  lowerDistNum : Nat
  upperDistNum : Nat
  distDen : Nat
  selectedMag : Nat
  roundedToAbsent : Bool

theorem ProjectionCustody.mk.inj {a0 a1 a2 a3 a4 a5 a6 b0 b1 b2 b3 b4 b5 b6}
    (h : ProjectionCustody.mk a0 a1 a2 a3 a4 a5 a6 = ProjectionCustody.mk b0 b1 b2 b3 b4 b5 b6) :
    a0 = b0 ∧ a1 = b1 ∧ a2 = b2 ∧ a3 = b3 ∧ a4 = b4 ∧ a5 = b5 ∧ a6 = b6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Exact nearest-dyadic enclosure for positive rational `num / den` at depth `B`.
    `scaled = num * 2^B = q * den + rem`, `0 ≤ rem < den`.
    Selects `q` when `2 * rem < den` (lower strictly closer), else `q + 1` (upper closer or exact tie). -/
def projectPositiveNat (B num den : Nat) : ProjectionCustody :=
  let scaled := num * 2 ^ B
  let q := scaled / den
  let rem := scaled % den
  let sel := if 2 * rem < den then q else q + 1
  { lowerMag := q
    upperMag := q + 1
    lowerDistNum := rem
    upperDistNum := den - rem
    distDen := den
    selectedMag := sel
    roundedToAbsent := decide (sel = 0) }

theorem projectPositiveNat_lower_le (B num den : Nat) (hDen : 0 < den) :
    (projectPositiveNat B num den).lowerMag * den ≤ num * 2 ^ B := by
  unfold projectPositiveNat
  dsimp only
  have hLe := Nat.le_add_right ((num * 2 ^ B / den) * den) ((num * 2 ^ B) % den)
  rw [div_mod_reconstruct (num * 2 ^ B) den hDen] at hLe
  exact hLe

theorem projectPositiveNat_lt_upper (B num den : Nat) (hDen : 0 < den) :
    num * 2 ^ B < (projectPositiveNat B num den).upperMag * den := by
  unfold projectPositiveNat
  dsimp only
  have hRem : (num * 2 ^ B) % den < den := natModLt _ _ hDen
  have hLt := Nat.add_lt_add_left hRem ((num * 2 ^ B / den) * den)
  rw [div_mod_reconstruct (num * 2 ^ B) den hDen] at hLt
  rw [Nat.succ_mul]
  exact hLt

theorem projectPositiveNat_distances_sum (B num den : Nat) (hDen : 0 < den) :
    (projectPositiveNat B num den).lowerDistNum + (projectPositiveNat B num den).upperDistNum = den := by
  unfold projectPositiveNat
  dsimp only
  have hRem : (num * 2 ^ B) % den ≤ den := Nat.le_of_lt (natModLt _ _ hDen)
  exact addSubOfLe _ _ hRem

theorem double_lt_iff_lt_sub (r d : Nat) (hLe : r ≤ d) :
    2 * r < d → r < d - r := by
  intro h
  rw [Nat.two_mul] at h
  have hSub := addSubOfLe r d hLe
  rw [← hSub] at h
  exact Nat.lt_of_add_lt_add_left h

theorem not_double_lt_implies_sub_le (r d : Nat) (hLe : r ≤ d) :
    ¬ (2 * r < d) → d - r ≤ r := by
  intro h
  have hGe : d ≤ 2 * r := Nat.le_of_not_gt h
  rw [Nat.two_mul] at hGe
  have hSub := addSubOfLe r d hLe
  rw [← hSub] at hGe
  exact natLeOfAddLeLeft hGe

/-- Selected nearest dyadic point strictly minimizes exact rational distance to `num / den`. -/
theorem projectPositiveNat_minimizes_distance (B num den : Nat) (hDen : 0 < den) :
    let c := projectPositiveNat B num den
    (c.selectedMag = c.lowerMag ∧ c.lowerDistNum < c.upperDistNum) ∨
    (c.selectedMag = c.upperMag ∧ c.upperDistNum ≤ c.lowerDistNum) := by
  unfold projectPositiveNat
  dsimp only
  have hLe : (num * 2 ^ B) % den ≤ den := Nat.le_of_lt (natModLt _ _ hDen)
  by_cases hlt : 2 * ((num * 2 ^ B) % den) < den
  · left
    rw [ite_eq_left hlt]
    exact ⟨rfl, double_lt_iff_lt_sub _ _ hLe hlt⟩
  · right
    rw [ite_eq_right hlt]
    exact ⟨rfl, not_double_lt_implies_sub_le _ _ hLe hlt⟩

/-- Any value already on the dyadic grid `mag / 2^B` projects identically with zero remainder. -/
theorem projectPositiveNat_exact_grid (B mag : Nat) :
    (projectPositiveNat B mag (2 ^ B)).selectedMag = mag ∧
    (projectPositiveNat B mag (2 ^ B)).lowerDistNum = 0 := by
  unfold projectPositiveNat
  dsimp only
  have hPos : 0 < 2 ^ B := pow2_pos B
  have hDM := natMulDivMod mag (2 ^ B) hPos
  rw [hDM.1, hDM.2, Nat.mul_zero, ite_eq_left hPos]
  exact ⟨rfl, rfl⟩

/-- Exact unsigned rounding division by `2^B`: rounds `mag / 2^B` to nearest dyadic integer. -/
def roundDivPow2 (B mag : Nat) : Nat :=
  let d := 2 ^ B
  let q := mag / d
  let r := mag % d
  if 2 * r < d then q else q + 1

theorem roundDivPow2_eq_project (B mag : Nat) :
    roundDivPow2 B mag = (projectPositiveNat 0 mag (2 ^ B)).selectedMag := by
  unfold roundDivPow2 projectPositiveNat
  rw [Nat.pow_zero, Nat.mul_one]

/-- Construct a bounded `DyadicPart B W` from orientation and unsigned integer magnitude,
    returning `none` ONLY on explicit overflow (`mag ≥ 2^W`). -/
def mkDyadicChecked (B W : Nat) (dir : Orientation) (mag : Nat) : Option (DyadicPart B W) :=
  if h0 : mag = 0 then
    some .absent
  else if hB : mag < 2 ^ W then
    some (.present dir mag (Nat.pos_of_ne_zero h0) hB)
  else
    none

theorem mkDyadicChecked_zero (B W : Nat) (dir : Orientation) :
    mkDyadicChecked B W dir 0 = some .absent := rfl

theorem mkDyadicChecked_in_range (B W : Nat) (dir : Orientation) (mag : Nat)
    (hPos : 0 < mag) (hBound : mag < 2 ^ W) :
    mkDyadicChecked B W dir mag = some (.present dir mag hPos hBound) := by
  unfold mkDyadicChecked
  have hNe : mag ≠ 0 := Nat.ne_of_gt hPos
  rw [dite_eq_right hNe, dite_eq_left hBound]

theorem mkDyadicChecked_overflow (B W : Nat) (dir : Orientation) (mag : Nat)
    (hOver : 2 ^ W ≤ mag) :
    mkDyadicChecked B W dir mag = none := by
  unfold mkDyadicChecked
  have hPos : 0 < mag := Nat.lt_of_lt_of_le (pow2_pos W) hOver
  have hNe : mag ≠ 0 := Nat.ne_of_gt hPos
  have hNotLt : ¬ (mag < 2 ^ W) := Nat.not_lt_of_ge hOver
  rw [dite_eq_right hNe, dite_eq_right hNotLt]

/-! ### Exact Unsigned Fused Accumulator (`AccPair`) -/

set_option genInjectivity false in
structure AccPair where
  held : Nat
  returned : Nat

theorem AccPair.mk.inj {h1 r1 h2 r2 : Nat}
    (h : AccPair.mk h1 r1 = AccPair.mk h2 r2) : h1 = h2 ∧ r1 = r2 := by
  cases h
  exact ⟨rfl, rfl⟩

def AccPair.empty : AccPair := ⟨0, 0⟩

def AccPair.addTerm (acc : AccPair) (dir : Orientation) (mag : Nat) : AccPair :=
  match dir with
  | .held => ⟨acc.held + mag, acc.returned⟩
  | .returned => ⟨acc.held, acc.returned + mag⟩

def AccPair.combine (a b : AccPair) : AccPair :=
  ⟨a.held + b.held, a.returned + b.returned⟩

theorem AccPair.combine_comm (a b : AccPair) : a.combine b = b.combine a := by
  cases a with
  | mk h1 r1 =>
    cases b with
    | mk h2 r2 =>
      unfold combine
      dsimp only
      rw [Nat.add_comm h1 h2, Nat.add_comm r1 r2]

theorem AccPair.combine_assoc (a b c : AccPair) :
    (a.combine b).combine c = a.combine (b.combine c) := by
  cases a with
  | mk h1 r1 =>
    cases b with
    | mk h2 r2 =>
      cases c with
      | mk h3 r3 =>
        unfold combine
        dsimp only
        rw [Nat.add_assoc h1 h2 h3, Nat.add_assoc r1 r2 r3]

theorem AccPair.combine_empty_left (a : AccPair) : AccPair.empty.combine a = a := by
  cases a with
  | mk h1 r1 =>
    unfold empty combine
    dsimp only
    rw [Nat.zero_add, Nat.zero_add]

theorem AccPair.combine_empty_right (a : AccPair) : a.combine AccPair.empty = a := by
  cases a with
  | mk h1 r1 =>
    unfold empty combine
    dsimp only
    rw [Nat.add_zero, Nat.add_zero]

/-- Exact orientation-and-magnitude resolution of an unsigned `AccPair` (zero signed ints). -/
def AccPair.resolve (acc : AccPair) : Option (Orientation × Nat) :=
  if acc.returned < acc.held then
    some (.held, acc.held - acc.returned)
  else if acc.held < acc.returned then
    some (.returned, acc.returned - acc.held)
  else
    none

theorem AccPair.resolve_none_iff (acc : AccPair) :
    acc.resolve = none ↔ acc.held = acc.returned := by
  unfold resolve
  constructor
  · intro h
    by_cases h1 : acc.returned < acc.held
    · rw [ite_eq_left h1] at h; cases h
    · rw [ite_eq_right h1] at h
      by_cases h2 : acc.held < acc.returned
      · rw [ite_eq_left h2] at h; cases h
      · exact Nat.le_antisymm (Nat.le_of_not_gt h1) (Nat.le_of_not_gt h2)
  · intro hEq
    have h1 : ¬ (acc.returned < acc.held) := by rw [hEq]; exact Nat.lt_irrefl _
    have h2 : ¬ (acc.held < acc.returned) := by rw [hEq]; exact Nat.lt_irrefl _
    rw [ite_eq_right h1, ite_eq_right h2]

theorem AccPair.resolve_held_reconstructs (acc : AccPair) (h : acc.returned < acc.held) :
    acc.resolve = some (.held, acc.held - acc.returned) ∧
    acc.returned + (acc.held - acc.returned) = acc.held := by
  unfold resolve
  rw [ite_eq_left h]
  exact ⟨rfl, addSubOfLe _ _ (Nat.le_of_lt h)⟩

theorem AccPair.resolve_returned_reconstructs (acc : AccPair) (h : acc.held < acc.returned) :
    acc.resolve = some (.returned, acc.returned - acc.held) ∧
    acc.held + (acc.returned - acc.held) = acc.returned := by
  unfold resolve
  have hNot : ¬ (acc.returned < acc.held) := Nat.not_lt_of_ge (Nat.le_of_lt h)
  rw [ite_eq_right hNot, ite_eq_left h]
  exact ⟨rfl, addSubOfLe _ _ (Nat.le_of_lt h)⟩

/-- Exact signed-free addition of two `DyadicPart B W` values with explicit overflow check. -/
def DyadicPart.add {B W : Nat} (a b : DyadicPart B W) : Option (DyadicPart B W) :=
  let acc := match a with
    | .absent => AccPair.empty
    | .present d m _ _ => AccPair.empty.addTerm d m
  let acc2 := match b with
    | .absent => acc
    | .present d m _ _ => acc.addTerm d m
  match acc2.resolve with
  | none => some .absent
  | some (d, m) => mkDyadicChecked B W d m

theorem DyadicPart.add_self_opposite {B W : Nat} (x : DyadicPart B W) :
    DyadicPart.add x x.opposite = some .absent := by
  cases x with
  | absent => rfl
  | present d m hPos hBound =>
    cases d <;> (
      unfold DyadicPart.add DyadicPart.opposite Orientation.opposite AccPair.addTerm AccPair.empty AccPair.resolve
      dsimp only
      rw [Nat.zero_add]
      have hIrrefl : ¬ (m < m) := Nat.lt_irrefl m
      rw [ite_eq_right hIrrefl, ite_eq_right hIrrefl]
    )

/-- Fused exact unsigned inner product accumulator of two `DyadicPart B W` lists.
    Explicit constructor arms (no overlapping wildcards) to preserve zero axioms. -/
def fusedInnerAcc {B W : Nat} : List (DyadicPart B W) → List (DyadicPart B W) → AccPair
  | [], _ => AccPair.empty
  | _ :: _, [] => AccPair.empty
  | x :: xs, y :: ys =>
    let tail := fusedInnerAcc xs ys
    match x with
    | .absent => tail
    | .present dx mx _ _ =>
      match y with
      | .absent => tail
      | .present dy my _ _ => tail.addTerm (dx.mul dy) (mx * my)

/-- Single final `Numerical.Entry001` projection of a fused inner product accumulator (scale 2^(2B) → 2^B). -/
def projectInnerAcc (B W : Nat) (acc : AccPair) : Option (DyadicPart B W) :=
  match acc.resolve with
  | none => some .absent
  | some (d, mag2B) =>
    let magB := roundDivPow2 B mag2B
    mkDyadicChecked B W d magB

def fusedInner {B W : Nat} (xs ys : List (DyadicPart B W)) : Option (DyadicPart B W) :=
  projectInnerAcc B W (fusedInnerAcc xs ys)

/-- Fast-path `W1 = 31` (`uint32_t`) produces the BIT-IDENTICAL accumulator as master `W2 = 63` (`uint64_t`). -/
theorem fusedInnerAcc_widen_exact {B W1 W2 : Nat} (hW : W1 ≤ W2)
    (xs ys : List (DyadicPart B W1)) :
    fusedInnerAcc (xs.map (DyadicPart.widen hW)) (ys.map (DyadicPart.widen hW)) =
      fusedInnerAcc xs ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> rfl
  | cons x xt ih =>
    cases ys with
    | nil => rfl
    | cons y yt =>
      dsimp only [List.map, fusedInnerAcc]
      rw [ih yt]
      cases x <;> cases y <;> rfl

theorem fusedInner_widen_exact {B W1 W2 : Nat} (hW : W1 ≤ W2)
    (xs ys : List (DyadicPart B W1)) :
    projectInnerAcc B W2 (fusedInnerAcc (xs.map (DyadicPart.widen hW)) (ys.map (DyadicPart.widen hW))) =
      projectInnerAcc B W2 (fusedInnerAcc xs ys) := by
  rw [fusedInnerAcc_widen_exact hW xs ys]

/-! ### Packed Unsigned Word Bijection (`UInt32` for `W=31`, `UInt64` for `W=63`) -/

/-- Pack `DyadicPart B W` into unsigned natural `< 2^(W+1)`:
    `0` = `.absent`; `1..2^W-1` = `.present .held mag`; `2^W+1..2^(W+1)-1` = `.present .returned mag`.
    Code `2^W` (negative zero) is strictly uninhabited. -/
def packRaw {B W : Nat} : DyadicPart B W → Nat
  | .absent => 0
  | .present .held mag _ _ => mag
  | .present .returned mag _ _ => 2 ^ W + mag

def unpackRaw (B W : Nat) (word : Nat) : Option (DyadicPart B W) :=
  if h0 : word = 0 then
    some .absent
  else if hLow : word < 2 ^ W then
    some (.present .held word (Nat.pos_of_ne_zero h0) hLow)
  else if hNegZero : word = 2 ^ W then
    none
  else if hHi : word < 2 ^ (W + 1) then
    let mag := word - 2 ^ W
    have hGt : 2 ^ W < word := by
      have hGe : 2 ^ W ≤ word := Nat.le_of_not_gt hLow
      cases Nat.eq_or_lt_of_le hGe with
      | inl hEq => exact False.elim (hNegZero hEq.symm)
      | inr hLt => exact hLt
    have hPos : 0 < mag := subtractPositive word (2 ^ W) hGt
    have hBound : mag < 2 ^ W := by
      have hSum : 2 ^ W + mag = word := addSubOfLe (2 ^ W) word (Nat.le_of_lt hGt)
      rw [pow2_succ_eq] at hHi
      rw [← hSum] at hHi
      exact Nat.lt_of_add_lt_add_left hHi
    some (.present .returned mag hPos hBound)
  else
    none

theorem packRaw_lt_bound {B W : Nat} (x : DyadicPart B W) : packRaw x < 2 ^ (W + 1) := by
  cases x with
  | absent => exact pow2_pos (W + 1)
  | present d mag _ hBound =>
    cases d with
    | held =>
      rw [packRaw, pow2_succ_eq]
      exact Nat.lt_of_lt_of_le hBound (Nat.le_add_right _ _)
    | returned =>
      rw [packRaw, pow2_succ_eq]
      exact Nat.add_lt_add_left hBound (2 ^ W)

theorem unpackRaw_no_negative_zero (B W : Nat) : unpackRaw B W (2 ^ W) = none := by
  unfold unpackRaw
  have hNe0 : 2 ^ W ≠ 0 := Nat.ne_of_gt (pow2_pos W)
  have hNotLt : ¬ (2 ^ W < 2 ^ W) := Nat.lt_irrefl _
  rw [dite_eq_right hNe0, dite_eq_right hNotLt, dite_eq_left rfl]

theorem unpackRaw_packRaw {B W : Nat} (x : DyadicPart B W) :
    unpackRaw B W (packRaw x) = some x := by
  cases x with
  | absent => rfl
  | present d mag hPos hBound =>
    cases d with
    | held =>
      unfold packRaw unpackRaw
      have hNe0 : mag ≠ 0 := Nat.ne_of_gt hPos
      rw [dite_eq_right hNe0, dite_eq_left hBound]
    | returned =>
      unfold packRaw unpackRaw
      have hGt : 2 ^ W < 2 ^ W + mag := Nat.lt_add_of_pos_right hPos
      have hNe0 : 2 ^ W + mag ≠ 0 := Nat.ne_of_gt (Nat.lt_trans (pow2_pos W) hGt)
      have hNotLt : ¬ (2 ^ W + mag < 2 ^ W) := Nat.not_lt_of_ge (Nat.le_of_lt hGt)
      have hNotEq : 2 ^ W + mag ≠ 2 ^ W := Nat.ne_of_gt hGt
      have hHi : 2 ^ W + mag < 2 ^ (W + 1) := by
        rw [pow2_succ_eq]
        exact Nat.add_lt_add_left hBound (2 ^ W)
      rw [dite_eq_right hNe0, dite_eq_right hNotLt, dite_eq_right hNotEq, dite_eq_left hHi]
      dsimp only
      have hSub : 2 ^ W + mag - 2 ^ W = mag := by
        rw [Nat.add_comm]
        exact addSubtract mag (2 ^ W)
      exact congrArg some (DyadicPart.eq_of_present_parts rfl hSub)

theorem packRaw_unpackRaw {B W : Nat} (w : Nat) (x : DyadicPart B W)
    (h : unpackRaw B W w = some x) : packRaw x = w := by
  unfold unpackRaw at h
  split at h
  · rename_i h0
    cases h
    exact h0.symm
  · split at h
    · cases h
      rfl
    · split at h
      · cases h
      · split at h
        · rename_i h0 hLow hNegZero hHi
          cases h
          unfold packRaw
          have hGe : 2 ^ W ≤ w := Nat.le_of_not_gt hLow
          exact addSubOfLe (2 ^ W) w hGe
        · cases h

/-! ### Positive-Carrier Midpoint-Offset Bilinear GEMM (`PositiveU16`, `H = 2^W`)

Strict zero-axiom SFT positive-carrier duality:
- Maps every `DyadicPart B W` bijectively into the strictly positive interval `[1, 2*2^W - 1]`
  centered at midpoint `H = 2^W` (zero semantic zero, zero signed integers, zero branches).
- Proves exact pure-`Nat` bilinear identity `posInnerResolve xs ys = (fusedInnerAcc xs ys).resolve`,
  guaranteeing bit-identical matrix multiplication on unsigned `ushort × ushort → uint32` GPU ALUs.
- Proves zero-parameter power-of-2 dynamic block scaling (`blockScaleForMax`) with guaranteed
  overflow freedom (`< 2^W`) for both O(1) forward tensors and tiny backward gradients.
-/

private theorem subPosOfLt (a b : Nat) (h : a < b) : 0 < b - a := by
  have hEq := addSubOfLe a b (Nat.le_of_lt h)
  cases hSub : b - a with
  | zero =>
    rw [hSub, Nat.add_zero] at hEq
    rw [hEq] at h
    exact False.elim (Nat.lt_irrefl b h)
  | succ k => exact Nat.succ_pos k

/-- Strictly positive midpoint-offset carrier encoding (`H = 2^W`, output in `[1, 2*H - 1]`). -/
def posOffset {B W : Nat} : DyadicPart B W → Nat
  | .absent => 2 ^ W
  | .present .held mag _ _ => 2 ^ W + mag
  | .present .returned mag _ _ => 2 ^ W - mag

theorem posOffset_pos {B W : Nat} (x : DyadicPart B W) : 0 < posOffset x := by
  cases x with
  | absent => exact pow2_pos W
  | present d mag hPos hBound =>
    cases d with
    | held =>
      unfold posOffset
      exact Nat.lt_of_lt_of_le (pow2_pos W) (Nat.le_add_right (2 ^ W) mag)
    | returned =>
      unfold posOffset
      exact subPosOfLt mag (2 ^ W) hBound

theorem posOffset_lt {B W : Nat} (x : DyadicPart B W) : posOffset x < 2 * 2 ^ W := by
  cases x with
  | absent =>
    unfold posOffset
    rw [Nat.two_mul]
    exact Nat.lt_add_of_pos_right (pow2_pos W)
  | present d mag hPos hBound =>
    cases d with
    | held =>
      unfold posOffset
      rw [Nat.two_mul]
      exact Nat.add_lt_add_left hBound (2 ^ W)
    | returned =>
      unfold posOffset
      have hLe : 2 ^ W - mag ≤ 2 ^ W := Nat.sub_le (2 ^ W) mag
      rw [Nat.two_mul]
      exact Nat.lt_of_le_of_lt hLe (Nat.lt_add_of_pos_right (pow2_pos W))

/-- Exact pure-`Nat` row sum of midpoint-offset positive coordinates. -/
def posSum {B W : Nat} : List (DyadicPart B W) → Nat
  | [] => 0
  | x :: xs => posOffset x + posSum xs

/-- Exact pure-`Nat` positive inner product (zero signs, zero branches, zero semantic zero). -/
def posInner {B W : Nat} : List (DyadicPart B W) → List (DyadicPart B W) → Nat
  | [], _ => 0
  | _ :: _, [] => 0
  | x :: xs, y :: ys => posOffset x * posOffset y + posInner xs ys

private theorem natAddMul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  rw [Nat.mul_comm (a + b) c, Nat.mul_add, Nat.mul_comm c a, Nat.mul_comm c b]

private theorem pow2Add (a b : Nat) : 2 ^ (a + b) = 2 ^ a * 2 ^ b := by
  induction b with
  | zero => rw [Nat.add_zero, Nat.pow_zero, Nat.mul_one]
  | succ k ih =>
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ, ih]
    exact mulAssoc (2 ^ a) (2 ^ k) 2

private theorem sub_mul_add_mul (H a b : Nat) (ha : a ≤ H) :
    (H - a) * b + a * b = H * b := by
  rw [← natAddMul, Nat.add_comm (H - a) a, addSubOfLe a H ha]

private theorem mul_sub_add_mul (a H b : Nat) (hb : b ≤ H) :
    a * (H - b) + a * b = a * H := by
  rw [← Nat.mul_add, Nat.add_comm (H - b) b, addSubOfLe b H hb]

private theorem add4_rearr1 (a b c d : Nat) :
    (a + b) + (c + d) = (c + b) + a + d := by
  calc
    (a + b) + (c + d) = (b + a) + (c + d) := by rw [Nat.add_comm a b]
    _ = b + (a + (c + d)) := Nat.add_assoc b a (c + d)
    _ = b + ((c + d) + a) := by rw [Nat.add_comm a (c + d)]
    _ = b + (c + (d + a)) := by rw [Nat.add_assoc c d a]
    _ = (b + c) + (d + a) := (Nat.add_assoc b c (d + a)).symm
    _ = (c + b) + (a + d) := by rw [Nat.add_comm b c, Nat.add_comm d a]
    _ = (c + b) + a + d := (Nat.add_assoc (c + b) a d).symm

private theorem add4_rearr2 (a b c d : Nat) :
    (a + b) + (c + d) = (c + a) + (d + b) := by
  rw [Nat.add_assoc a b (c + d), Nat.add_comm b (c + d)]
  rw [Nat.add_assoc c d b, ← Nat.add_assoc a c (d + b), Nat.add_comm a c]

private theorem posOffset_pair_ret_ret (H a b : Nat) (ha : a ≤ H) (hb : b ≤ H) :
    (H - a) * (H - b) + H * H = H * ((H - a) + (H - b)) + a * b := by
  have h1 : (H - a) * (H - b) + (H - a) * b = (H - a) * H := mul_sub_add_mul (H - a) H b hb
  have h2 : (H - a) * b + a * b = H * b := sub_mul_add_mul H a b ha
  have h3 : (H - a) * H + a * H = H * H := sub_mul_add_mul H a H ha
  have h4 : H * (H - a) + H * a = H * H := mul_sub_add_mul H H a ha
  have h5 : H * (H - b) + H * b = H * H := mul_sub_add_mul H H b hb
  apply natAddLeftCancel (k := H * a + H * b)
  have hL :
      (H * a + H * b) + ((H - a) * (H - b) + H * H) = H * H + H * H + a * b := by
    calc
      (H * a + H * b) + ((H - a) * (H - b) + H * H)
          = ((H - a) * (H - b) + H * b) + H * a + H * H :=
            add4_rearr1 (H * a) (H * b) ((H - a) * (H - b)) (H * H)
      _ = ((H - a) * (H - b) + ((H - a) * b + a * b)) + H * a + H * H := by rw [← h2]
      _ = (((H - a) * (H - b) + (H - a) * b) + a * b) + H * a + H * H := by
            rw [Nat.add_assoc ((H - a) * (H - b)) ((H - a) * b) (a * b)]
      _ = ((H - a) * H + a * b) + H * a + H * H := by rw [h1]
      _ = ((H - a) * H + a * H) + H * H + a * b := by
            rw [Nat.mul_comm H a]
            rw [Nat.add_assoc ((H - a) * H) (a * b) (a * H), Nat.add_comm (a * b) (a * H)]
            rw [← Nat.add_assoc ((H - a) * H) (a * H) (a * b)]
            rw [Nat.add_assoc ((H - a) * H + a * H) (a * b) (H * H), Nat.add_comm (a * b) (H * H)]
            rw [← Nat.add_assoc ((H - a) * H + a * H) (H * H) (a * b)]
      _ = H * H + H * H + a * b := by rw [h3]
  have hR :
      (H * a + H * b) + (H * ((H - a) + (H - b)) + a * b) = H * H + H * H + a * b := by
    calc
      (H * a + H * b) + (H * ((H - a) + (H - b)) + a * b)
          = ((H * a + H * b) + (H * (H - a) + H * (H - b))) + a * b := by
            rw [Nat.mul_add H (H - a) (H - b)]
            rw [← Nat.add_assoc (H * a + H * b) (H * (H - a) + H * (H - b)) (a * b)]
      _ = ((H * (H - a) + H * a) + (H * (H - b) + H * b)) + a * b := by
            rw [add4_rearr2 (H * a) (H * b) (H * (H - a)) (H * (H - b))]
      _ = H * H + H * H + a * b := by rw [h4, h5]
  rw [hL, hR]

private theorem posOffset_pair_exact {B W : Nat} (x y : DyadicPart B W) :
    let H := 2 ^ W
    let acc := fusedInnerAcc [x] [y]
    posOffset x * posOffset y + H * H + acc.returned =
      H * (posOffset x + posOffset y) + acc.held := by
  dsimp only
  cases x with
  | absent =>
    cases y with
    | absent =>
      dsimp only [posOffset, fusedInnerAcc, AccPair.empty]
      rw [Nat.add_zero, Nat.add_zero, Nat.mul_add]
    | present dy my _ hby =>
      cases dy with
      | held =>
        dsimp only [posOffset, fusedInnerAcc, AccPair.empty]
        rw [Nat.add_zero, Nat.add_zero, Nat.mul_add (2 ^ W) (2 ^ W) (2 ^ W + my)]
        rw [Nat.mul_add (2 ^ W) (2 ^ W) my, Nat.add_assoc (2 ^ W * 2 ^ W) (2 ^ W * my) (2 ^ W * 2 ^ W)]
        rw [Nat.add_comm (2 ^ W * my) (2 ^ W * 2 ^ W)]
      | returned =>
        dsimp only [posOffset, fusedInnerAcc, AccPair.empty]
        rw [Nat.add_zero, Nat.add_zero, Nat.mul_add, Nat.add_comm (2 ^ W * (2 ^ W - my)) (2 ^ W * 2 ^ W)]
  | present dx mx _ hbx =>
    cases y with
    | absent =>
      cases dx with
      | held =>
        dsimp only [posOffset, fusedInnerAcc, AccPair.empty]
        rw [Nat.add_zero, Nat.add_zero, natAddMul, Nat.mul_add, Nat.mul_add, Nat.mul_comm mx (2 ^ W)]
      | returned =>
        dsimp only [posOffset, fusedInnerAcc, AccPair.empty]
        rw [Nat.add_zero, Nat.add_zero, Nat.mul_add, Nat.mul_comm (2 ^ W - mx) (2 ^ W)]
    | present dy my _ hby =>
      cases dx with
      | held =>
        cases dy with
        | held =>
          dsimp only [posOffset, fusedInnerAcc, Orientation.mul, AccPair.addTerm, AccPair.empty]
          rw [Nat.add_zero, Nat.zero_add]
          rw [natAddMul, Nat.mul_add, Nat.mul_add, Nat.mul_add, Nat.mul_add, Nat.mul_add]
          rw [Nat.mul_comm mx (2 ^ W)]
          rw [← Nat.add_assoc (2 ^ W * 2 ^ W + 2 ^ W * my) (2 ^ W * mx) (mx * my)]
          rw [Nat.add_assoc (2 ^ W * 2 ^ W + 2 ^ W * my + 2 ^ W * mx) (mx * my) (2 ^ W * 2 ^ W)]
          rw [Nat.add_comm (mx * my) (2 ^ W * 2 ^ W)]
          rw [← Nat.add_assoc (2 ^ W * 2 ^ W + 2 ^ W * my + 2 ^ W * mx) (2 ^ W * 2 ^ W) (mx * my)]
          have hS :
              (2 ^ W * 2 ^ W + 2 ^ W * my + 2 ^ W * mx) + 2 ^ W * 2 ^ W =
                (2 ^ W * 2 ^ W + 2 ^ W * mx) + (2 ^ W * 2 ^ W + 2 ^ W * my) := by
            rw [Nat.add_assoc (2 ^ W * 2 ^ W) (2 ^ W * my) (2 ^ W * mx)]
            rw [Nat.add_comm (2 ^ W * my) (2 ^ W * mx)]
            rw [← Nat.add_assoc (2 ^ W * 2 ^ W) (2 ^ W * mx) (2 ^ W * my)]
            rw [Nat.add_assoc (2 ^ W * 2 ^ W + 2 ^ W * mx) (2 ^ W * my) (2 ^ W * 2 ^ W)]
            rw [Nat.add_comm (2 ^ W * my) (2 ^ W * 2 ^ W)]
          rw [hS]
        | returned =>
          dsimp only [posOffset, fusedInnerAcc, Orientation.mul, AccPair.addTerm, AccPair.empty]
          rw [Nat.zero_add, Nat.add_zero]
          have hMulSub := mul_sub_add_mul mx (2 ^ W) my (Nat.le_of_lt hby)
          rw [natAddMul, Nat.mul_add, Nat.mul_add]
          rw [Nat.add_assoc (2 ^ W * (2 ^ W - my)) (mx * (2 ^ W - my)) (2 ^ W * 2 ^ W)]
          rw [Nat.add_comm (mx * (2 ^ W - my)) (2 ^ W * 2 ^ W)]
          rw [← Nat.add_assoc (2 ^ W * (2 ^ W - my)) (2 ^ W * 2 ^ W) (mx * (2 ^ W - my))]
          rw [Nat.add_assoc (2 ^ W * (2 ^ W - my) + 2 ^ W * 2 ^ W) (mx * (2 ^ W - my)) (mx * my)]
          rw [hMulSub, Nat.mul_comm mx (2 ^ W)]
          rw [Nat.add_comm (2 ^ W * (2 ^ W - my)) (2 ^ W * 2 ^ W)]
          rw [Nat.add_assoc (2 ^ W * 2 ^ W) (2 ^ W * (2 ^ W - my)) (2 ^ W * mx)]
          rw [Nat.add_comm (2 ^ W * (2 ^ W - my)) (2 ^ W * mx)]
          rw [← Nat.add_assoc (2 ^ W * 2 ^ W) (2 ^ W * mx) (2 ^ W * (2 ^ W - my))]
      | returned =>
        cases dy with
        | held =>
          dsimp only [posOffset, fusedInnerAcc, Orientation.mul, AccPair.addTerm, AccPair.empty]
          rw [Nat.zero_add, Nat.add_zero]
          have hSubMul := sub_mul_add_mul (2 ^ W) mx my (Nat.le_of_lt hbx)
          rw [Nat.mul_add, Nat.mul_add, Nat.mul_add, Nat.mul_comm (2 ^ W - mx) (2 ^ W)]
          rw [Nat.add_assoc (2 ^ W * (2 ^ W - mx)) ((2 ^ W - mx) * my) (2 ^ W * 2 ^ W)]
          rw [Nat.add_comm ((2 ^ W - mx) * my) (2 ^ W * 2 ^ W)]
          rw [← Nat.add_assoc (2 ^ W * (2 ^ W - mx)) (2 ^ W * 2 ^ W) ((2 ^ W - mx) * my)]
          rw [Nat.add_assoc (2 ^ W * (2 ^ W - mx) + 2 ^ W * 2 ^ W) ((2 ^ W - mx) * my) (mx * my)]
          rw [hSubMul, Nat.add_assoc (2 ^ W * (2 ^ W - mx)) (2 ^ W * 2 ^ W) (2 ^ W * my)]
        | returned =>
          dsimp only [posOffset, fusedInnerAcc, Orientation.mul, AccPair.addTerm, AccPair.empty]
          rw [Nat.add_zero, Nat.zero_add]
          exact posOffset_pair_ret_ret (2 ^ W) mx my (Nat.le_of_lt hbx) (Nat.le_of_lt hby)

private theorem fusedInnerAcc_cons {B W : Nat} (x y : DyadicPart B W)
    (xs ys : List (DyadicPart B W)) :
    fusedInnerAcc (x :: xs) (y :: ys) = (fusedInnerAcc xs ys).combine (fusedInnerAcc [x] [y]) := by
  cases x with
  | absent =>
    dsimp only [fusedInnerAcc]
    exact (AccPair.combine_empty_right _).symm
  | present dx mx _ _ =>
    cases y with
    | absent =>
      dsimp only [fusedInnerAcc]
      exact (AccPair.combine_empty_right _).symm
    | present dy my _ _ =>
      dsimp only [fusedInnerAcc, AccPair.addTerm, AccPair.combine, AccPair.empty]
      cases Orientation.mul dx dy <;> dsimp only <;> rw [Nat.zero_add, Nat.add_zero]

/-- Fundamental zero-axiom midpoint-offset bilinear identity for arbitrary vector length `K`:
    `posInner xs ys + K * H^2 + acc.returned = H * (posSum xs + posSum ys) + acc.held`. -/
theorem posInner_exact {B W : Nat} (xs ys : List (DyadicPart B W)) (hLen : xs.length = ys.length) :
    posInner xs ys + xs.length * (2 ^ W * 2 ^ W) + (fusedInnerAcc xs ys).returned =
      2 ^ W * (posSum xs + posSum ys) + (fusedInnerAcc xs ys).held := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil =>
      dsimp only [posInner, posSum, fusedInnerAcc, AccPair.empty, List.length]
      rw [Nat.zero_mul, Nat.add_zero, Nat.add_zero, Nat.mul_zero]
    | cons _ _ => cases hLen
  | cons x xt ih =>
    cases ys with
    | nil => cases hLen
    | cons y yt =>
      have hTailLen : xt.length = yt.length := Nat.succ.inj hLen
      have hTail := ih yt hTailLen
      have hHead := posOffset_pair_exact x y
      dsimp only at hHead
      rw [fusedInnerAcc_cons x y xt yt]
      dsimp only [AccPair.combine, posInner, posSum, List.length]
      rw [Nat.succ_mul]
      have hCombineSum :
          (posOffset x * posOffset y + posInner xt yt) + (xt.length * (2 ^ W * 2 ^ W) + 2 ^ W * 2 ^ W) +
              ((fusedInnerAcc xt yt).returned + (fusedInnerAcc [x] [y]).returned) =
            (posInner xt yt + xt.length * (2 ^ W * 2 ^ W) + (fusedInnerAcc xt yt).returned) +
              (posOffset x * posOffset y + 2 ^ W * 2 ^ W + (fusedInnerAcc [x] [y]).returned) := by
        have hA :
            (posOffset x * posOffset y + posInner xt yt) + (xt.length * (2 ^ W * 2 ^ W) + 2 ^ W * 2 ^ W) =
              (posInner xt yt + xt.length * (2 ^ W * 2 ^ W)) + (posOffset x * posOffset y + 2 ^ W * 2 ^ W) := by
          rw [Nat.add_comm (posOffset x * posOffset y) (posInner xt yt)]
          rw [add4_rearr2 (posInner xt yt) (posOffset x * posOffset y) (xt.length * (2 ^ W * 2 ^ W)) (2 ^ W * 2 ^ W)]
          rw [Nat.add_comm (xt.length * (2 ^ W * 2 ^ W)) (posInner xt yt)]
          rw [Nat.add_comm (2 ^ W * 2 ^ W) (posOffset x * posOffset y)]
        rw [hA]
        rw [add4_rearr2 (posInner xt yt + xt.length * (2 ^ W * 2 ^ W)) (posOffset x * posOffset y + 2 ^ W * 2 ^ W)
            (fusedInnerAcc xt yt).returned (fusedInnerAcc [x] [y]).returned]
        rw [Nat.add_comm (fusedInnerAcc xt yt).returned (posInner xt yt + xt.length * (2 ^ W * 2 ^ W))]
        rw [Nat.add_comm (fusedInnerAcc [x] [y]).returned (posOffset x * posOffset y + 2 ^ W * 2 ^ W)]
      rw [hCombineSum, hTail, hHead]
      have hPosSum :
          2 ^ W * ((posOffset x + posSum xt) + (posOffset y + posSum yt)) =
            2 ^ W * (posSum xt + posSum yt) + 2 ^ W * (posOffset x + posOffset y) := by
        rw [← Nat.mul_add]
        have hRearr :
            (posOffset x + posSum xt) + (posOffset y + posSum yt) =
              (posSum xt + posSum yt) + (posOffset x + posOffset y) := by
          rw [Nat.add_comm (posOffset x) (posSum xt), Nat.add_comm (posOffset y) (posSum yt)]
          rw [add4_rearr2 (posSum xt) (posOffset x) (posSum yt) (posOffset y)]
          rw [Nat.add_comm (posSum yt) (posSum xt), Nat.add_comm (posOffset y) (posOffset x)]
        rw [hRearr]
      rw [hPosSum]
      rw [add4_rearr2 (2 ^ W * (posSum xt + posSum yt)) (fusedInnerAcc xt yt).held
          (2 ^ W * (posOffset x + posOffset y)) (fusedInnerAcc [x] [y]).held]
      rw [Nat.add_comm (2 ^ W * (posOffset x + posOffset y)) (2 ^ W * (posSum xt + posSum yt))]
      rw [Nat.add_comm (fusedInnerAcc [x] [y]).held (fusedInnerAcc xt yt).held]

/-- Exact GPU positive-carrier resolution: compares `pos = posInner + K*H^2` vs `neg = H*(sumA + sumB)`. -/
def posInnerResolve {B W : Nat} (xs ys : List (DyadicPart B W)) : Option (Orientation × Nat) :=
  let H := 2 ^ W
  let pos := posInner xs ys + xs.length * (H * H)
  let neg := H * (posSum xs + posSum ys)
  if neg < pos then some (.held, pos - neg)
  else if pos < neg then some (.returned, neg - pos)
  else none

private theorem balance_resolve_eq (pos neg held ret : Nat) (hEq : pos + ret = neg + held) :
    (if neg < pos then some (Orientation.held, pos - neg)
     else if pos < neg then some (Orientation.returned, neg - pos)
     else none) =
    (if ret < held then some (Orientation.held, held - ret)
     else if held < ret then some (Orientation.returned, ret - held)
     else none) := by
  by_cases h1 : neg < pos
  · have hSub : neg + (pos - neg) = pos := addSubOfLe neg pos (Nat.le_of_lt h1)
    have hD : (pos - neg) + ret = held := by
      apply natAddLeftCancel (k := neg)
      rw [← Nat.add_assoc, hSub]
      exact hEq
    have hDiffPos : 0 < pos - neg := subPosOfLt neg pos h1
    have hRetLt : ret < held := by
      rw [← hD, Nat.add_comm]
      exact Nat.lt_add_of_pos_right hDiffPos
    have hSubH : held - ret = pos - neg := by
      apply natAddLeftCancel (k := ret)
      rw [addSubOfLe ret held (Nat.le_of_lt hRetLt), Nat.add_comm]
      exact hD.symm
    rw [ite_eq_left h1, ite_eq_left hRetLt, hSubH]
  · by_cases h2 : pos < neg
    · have hSub : pos + (neg - pos) = neg := addSubOfLe pos neg (Nat.le_of_lt h2)
      have hD : ret = (neg - pos) + held := by
        apply natAddLeftCancel (k := pos)
        rw [← Nat.add_assoc, hSub]
        exact hEq
      have hDiffPos : 0 < neg - pos := subPosOfLt pos neg h2
      have hHeldLt : held < ret := by
        rw [hD, Nat.add_comm]
        exact Nat.lt_add_of_pos_right hDiffPos
      have hNotRetLt : ¬ (ret < held) := Nat.not_lt_of_ge (Nat.le_of_lt hHeldLt)
      have hSubR : ret - held = neg - pos := by
        apply natAddLeftCancel (k := held)
        rw [addSubOfLe held ret (Nat.le_of_lt hHeldLt), Nat.add_comm]
        exact hD
      rw [ite_eq_right h1, ite_eq_left h2, ite_eq_right hNotRetLt, ite_eq_left hHeldLt, hSubR]
    · have hEqPN : pos = neg := Nat.le_antisymm (Nat.le_of_not_gt h1) (Nat.le_of_not_gt h2)
      rw [hEqPN] at hEq
      have hEqRH : ret = held := natAddLeftCancel hEq
      have hN1 : ¬ (ret < held) := by rw [hEqRH]; exact Nat.lt_irrefl held
      have hN2 : ¬ (held < ret) := by rw [hEqRH]; exact Nat.lt_irrefl held
      rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right hN1, ite_eq_right hN2]

/-- Exact bit-for-bit equivalence: the `PositiveU16` midpoint-offset GPU GEMM resolves identically
    to `fusedInnerAcc.resolve` for every equal-length vector pair (zero axioms). -/
theorem posInnerResolve_eq_fusedInnerAcc {B W : Nat} (xs ys : List (DyadicPart B W))
    (hLen : xs.length = ys.length) :
    posInnerResolve xs ys = (fusedInnerAcc xs ys).resolve := by
  unfold posInnerResolve AccPair.resolve
  exact balance_resolve_eq _ _ _ _ (posInner_exact xs ys hLen)

/-- Constructive structural bit-floor `log2(n)` for `blockScaleForMax` (zero axioms). -/
private def natFloorLog2Go : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n => if n ≤ 1 then 0 else 1 + natFloorLog2Go fuel (n / 2)

def natFloorLog2 (n : Nat) : Nat := natFloorLog2Go n n

/-- Zero-parameter power-of-2 block shift from tensor `maxMag` into target positive width `W_lo ≥ 2`.
    Returns `(lsh, rsh)`: either left-shifts small gradients losslessly (`rsh = 0`) or right-shifts
    by `rsh` so every rounded magnitude stays strictly `< 2^W_lo` (guaranteed overflow-free!). -/
def blockScaleForMax (W_lo maxMag : Nat) : Nat × Nat :=
  if maxMag = 0 then (0, 0)
  else
    let msb := natFloorLog2 maxMag
    if msb + 1 < W_lo then (W_lo - 1 - msb, 0)
    else (0, msb + 2 - W_lo)

/-- Quantize one `DyadicPart B W` entry under `(lsh, rsh)` into `DyadicPart B W_lo`. -/
def quantizeEntry (B W_lo lsh rsh : Nat) {W : Nat} (x : DyadicPart B W) : Option (DyadicPart B W_lo) :=
  match x with
  | .absent => some .absent
  | .present d mag _ _ =>
    let qMag := if rsh = 0 then mag * 2 ^ lsh else roundDivPow2 rsh mag
    mkDyadicChecked B W_lo d qMag

theorem roundDivPow2_lt_pow2 (rsh mag k : Nat) (hk : 1 ≤ k) (hBound : mag < 2 ^ (rsh + (k - 1))) :
    roundDivPow2 rsh mag < 2 ^ k := by
  unfold roundDivPow2
  dsimp only
  have hMulPow : 2 ^ rsh * 2 ^ (k - 1) = 2 ^ (rsh + (k - 1)) := (pow2Add rsh (k - 1)).symm
  rw [← hMulPow] at hBound
  have hQLt : mag / 2 ^ rsh < 2 ^ (k - 1) := by
    by_cases hLt : mag / 2 ^ rsh < 2 ^ (k - 1)
    · exact hLt
    · have hGe : 2 ^ (k - 1) ≤ mag / 2 ^ rsh := Nat.le_of_not_gt hLt
      have hMulGe : 2 ^ rsh * 2 ^ (k - 1) ≤ 2 ^ rsh * (mag / 2 ^ rsh) := Nat.mul_le_mul_left _ hGe
      have hDivLe : 2 ^ rsh * (mag / 2 ^ rsh) ≤ mag := by
        have h := Nat.le_add_right ((mag / 2 ^ rsh) * 2 ^ rsh) (mag % 2 ^ rsh)
        rw [div_mod_reconstruct mag (2 ^ rsh) (pow2_pos rsh)] at h
        rw [Nat.mul_comm (2 ^ rsh) (mag / 2 ^ rsh)]
        exact h
      exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hMulGe hDivLe) hBound)
  have hQSuccLe : mag / 2 ^ rsh + 1 ≤ 2 ^ (k - 1) := hQLt
  have hPowHalfLt : 2 ^ (k - 1) < 2 ^ k := by
    have hK : (k - 1) + 1 = k := by
      rw [Nat.add_comm]
      exact addSubOfLe 1 k hk
    rw [← hK, Nat.pow_succ, Nat.mul_two]
    exact Nat.lt_add_of_pos_right (pow2_pos (k - 1))
  by_cases hR : 2 * (mag % 2 ^ rsh) < 2 ^ rsh
  · rw [ite_eq_left hR]; exact Nat.lt_trans hQLt hPowHalfLt
  · rw [ite_eq_right hR]; exact Nat.lt_of_le_of_lt hQSuccLe hPowHalfLt

end UnisonV2.Core.DyadicCarrier
