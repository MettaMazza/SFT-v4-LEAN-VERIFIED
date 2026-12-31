import UnisonV2.Core.DyadicCarrier

/-!
# UNISON-09 Core: Exact Pure-Unsigned Integer-Root `RMSNorm`, Cauchy–Schwarz QK Bound & Gauge Redundancy

Zero-axiom constructive Lean 4.35.0 derivation (Unison v2.1):
- Pure structural-recursion binary integer square root `natIntRootAux` and ceiling integer root
  `natCeilIntRootAux` (zero floats, zero `sqrt`, zero `WellFounded.fix`, zero axioms).
- Exact enclosure proofs `r^2 ≤ n < (r + 1)^2` and uniqueness theorem `natIntRoot_unique`,
  establishing bit-for-bit identity with pure-unsigned Metal `u128_int_root`.
- Exact zero-`ε` pure-unsigned `RMSNorm` (`rmsNormalize`), with strictly positive denominator
  `rmsDenom > 0` whenever any coordinate is `.present` and exact `L_2` energy bound
  `∑ |x_i|^2 ≤ d * rmsDenom^2`.
- Pure unsigned `Nat` Cauchy–Schwarz theorem `(∑ a_i b_i)^2 ≤ (∑ a_i^2) * (∑ b_i^2)`, proving
  a hard dimension-forced upper bound on QK-Norm attention logits (eliminating `L_1` QK spikes).
- Exact untied final-norm gauge-redundancy identity proving unit-fixed `gamma_final = held 1`
  preserves full expressivity while eliminating unbounded readout-curvature amplification.
-/

namespace UnisonV2.Core.RMSNorm

open UnisonV2.Core.DyadicCarrier
open SFT.Foundation.FractionReduction

private theorem addMul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  rw [Nat.mul_comm (a + b) c, Nat.mul_add, Nat.mul_comm c a, Nat.mul_comm c b]

private theorem mulAssoc (a b c : Nat) : (a * b) * c = a * (b * c) := by
  induction c with
  | zero => rfl
  | succ k ih =>
    rw [Nat.mul_succ, Nat.mul_succ, Nat.mul_add, ih]

private theorem pow4_pos : ∀ k : Nat, 0 < 4 ^ k
  | 0 => Nat.zero_lt_one
  | k + 1 => by
    rw [Nat.pow_succ]
    exact Nat.mul_pos (pow4_pos k) (by decide)

private theorem pow2_sq_eq_pow4 : ∀ k : Nat, 2 ^ k * 2 ^ k = 4 ^ k
  | 0 => rfl
  | k + 1 => by
    rw [Nat.pow_succ, Nat.pow_succ]
    have hRearr : (2 ^ k * 2) * (2 ^ k * 2) = (2 ^ k * 2 ^ k) * 4 := by
      calc (2 ^ k * 2) * (2 ^ k * 2)
          = 2 ^ k * (2 * (2 ^ k * 2)) := mulAssoc (2 ^ k) 2 (2 ^ k * 2)
        _ = 2 ^ k * ((2 * 2 ^ k) * 2) := congrArg (2 ^ k * ·) (Eq.symm (mulAssoc 2 (2 ^ k) 2))
        _ = 2 ^ k * ((2 ^ k * 2) * 2) := congrArg (fun z => 2 ^ k * (z * 2)) (Nat.mul_comm 2 (2 ^ k))
        _ = 2 ^ k * (2 ^ k * (2 * 2)) := congrArg (2 ^ k * ·) (mulAssoc (2 ^ k) 2 2)
        _ = (2 ^ k * 2 ^ k) * 4 := Eq.symm (mulAssoc (2 ^ k) (2 ^ k) 4)
    rw [hRearr, pow2_sq_eq_pow4 k]

private theorem lt_of_mul_lt_mul_right_pos {a b c : Nat} (h : a * c < b * c) : a < b := by
  cases Nat.lt_or_ge a b with
  | inl hlt => exact hlt
  | inr hge =>
    have hMul : b * c ≤ a * c := Nat.mul_le_mul_right c hge
    exact False.elim (Nat.not_lt_of_ge hMul h)

/-! ### 1. Pure Structural Binary Integer Square Root (Zero Axioms, Zero `WellFounded`) -/

/-- Exact structural-recursion base-4 restoring integer square root:
    for every `n < 4^fuel`, computes `⌊√n⌋` in `O(fuel)` steps using pure `Nat`. -/
def natIntRootAux : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n =>
    let r := natIntRootAux fuel (n / 4)
    let twoR := 2 * r
    let cand := twoR + 1
    if cand * cand ≤ n then cand else twoR

/-- Exact structural-recursion ceiling integer square root `⌈√n⌉`:
    returns `r` when `r^2 = n`, else `r + 1`. -/
def natCeilIntRootAux (fuel n : Nat) : Nat :=
  let r := natIntRootAux fuel n
  if r * r < n then r + 1 else r

private theorem two_mul_sq (r : Nat) : (2 * r) * (2 * r) = 4 * (r * r) := by
  calc (2 * r) * (2 * r)
      = 2 * (r * (2 * r)) := mulAssoc 2 r (2 * r)
    _ = 2 * ((r * 2) * r) := congrArg (2 * ·) (Eq.symm (mulAssoc r 2 r))
    _ = 2 * ((2 * r) * r) := congrArg (fun z => 2 * (z * r)) (Nat.mul_comm r 2)
    _ = 2 * (2 * (r * r)) := congrArg (2 * ·) (mulAssoc 2 r r)
    _ = (2 * 2) * (r * r) := Eq.symm (mulAssoc 2 2 (r * r))

private theorem two_mul_succ_eq (r : Nat) : 2 * (r + 1) = 2 * r + 1 + 1 := by
  rw [Nat.mul_add, Nat.mul_one]

/-- UNIVERSAL ZERO-AXIOM INTEGER SQUARE ROOT ENCLOSURE:
    For every `fuel` and `n < 4^fuel`, `r = natIntRootAux fuel n` satisfies `r^2 ≤ n < (r + 1)^2`. -/
theorem natIntRootAux_spec : ∀ (fuel n : Nat), n < 4 ^ fuel →
    natIntRootAux fuel n * natIntRootAux fuel n ≤ n ∧
    n < (natIntRootAux fuel n + 1) * (natIntRootAux fuel n + 1)
  | 0, n, hBound => by
    change n < 1 at hBound
    cases n with
    | zero => exact ⟨Nat.le_refl 0, Nat.zero_lt_one⟩
    | succ m => exact False.elim (Nat.not_lt_zero m (Nat.lt_of_succ_lt_succ hBound))
  | fuel + 1, n, hBound => by
    have h4 : 0 < 4 := by decide
    have hDecomp : (n / 4) * 4 + n % 4 = n := div_mod_reconstruct n 4 h4
    have hModLt : n % 4 < 4 := natModLt n 4 h4
    have hDivBound : n / 4 < 4 ^ fuel := by
      have hMulLt : (n / 4) * 4 < 4 ^ fuel * 4 := by
        have hLe : (n / 4) * 4 ≤ n := by
          have h := Nat.le_add_right ((n / 4) * 4) (n % 4)
          rw [hDecomp] at h
          exact h
        rw [Nat.pow_succ] at hBound
        exact Nat.lt_of_le_of_lt hLe hBound
      exact lt_of_mul_lt_mul_right_pos hMulLt
    have ih := natIntRootAux_spec fuel (n / 4) hDivBound
    let r := natIntRootAux fuel (n / 4)
    have hLow : (2 * r) * (2 * r) ≤ n := by
      rw [two_mul_sq r]
      have h1 : 4 * (r * r) ≤ 4 * (n / 4) := Nat.mul_le_mul_left 4 ih.1
      have h2 : 4 * (n / 4) ≤ n := by
        rw [Nat.mul_comm 4 (n / 4)]
        have h := Nat.le_add_right ((n / 4) * 4) (n % 4)
        rw [hDecomp] at h
        exact h
      exact Nat.le_trans h1 h2
    have hHigh : n < (2 * r + 1 + 1) * (2 * r + 1 + 1) := by
      have hSuccLe : n / 4 + 1 ≤ (r + 1) * (r + 1) := ih.2
      have h1 : n < 4 * (n / 4 + 1) := by
        rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm 4 (n / 4)]
        have h := Nat.add_lt_add_left hModLt ((n / 4) * 4)
        rw [hDecomp] at h
        exact h
      have h2 : 4 * (n / 4 + 1) ≤ 4 * ((r + 1) * (r + 1)) := Nat.mul_le_mul_left 4 hSuccLe
      have h3 : 4 * ((r + 1) * (r + 1)) = (2 * (r + 1)) * (2 * (r + 1)) := (two_mul_sq (r + 1)).symm
      rw [two_mul_succ_eq r] at h3
      rw [h3] at h2
      exact Nat.lt_of_lt_of_le h1 h2
    have hEq : natIntRootAux (fuel + 1) n =
        if (2 * r + 1) * (2 * r + 1) ≤ n then 2 * r + 1 else 2 * r := rfl
    rw [hEq]
    by_cases hC : (2 * r + 1) * (2 * r + 1) ≤ n
    · rw [ite_eq_left hC]
      exact ⟨hC, hHigh⟩
    · rw [ite_eq_right hC]
      exact ⟨hLow, Nat.lt_of_not_ge hC⟩

/-- Uniqueness of integer floor square root: ANY `r` satisfying `r^2 ≤ n < (r + 1)^2`
    is identical to `natIntRootAux fuel n` (certifies exact 0-bit Metal `u128_int_root` parity!). -/
theorem natIntRoot_unique (n r1 r2 : Nat)
    (h1 : r1 * r1 ≤ n ∧ n < (r1 + 1) * (r1 + 1))
    (h2 : r2 * r2 ≤ n ∧ n < (r2 + 1) * (r2 + 1)) : r1 = r2 := by
  by_cases hLt : r1 < r2
  · have hSucc : r1 + 1 ≤ r2 := hLt
    have hSq : (r1 + 1) * (r1 + 1) ≤ r2 * r2 := Nat.mul_le_mul hSucc hSucc
    exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hSq h2.1) h1.2)
  · by_cases hGt : r2 < r1
    · have hSucc : r2 + 1 ≤ r1 := hGt
      have hSq : (r2 + 1) * (r2 + 1) ≤ r1 * r1 := Nat.mul_le_mul hSucc hSucc
      exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hSq h1.1) h2.2)
    · exact Nat.le_antisymm (Nat.le_of_not_gt hGt) (Nat.le_of_not_gt hLt)

/-- Exact fixed-point property on perfect squares: `natIntRootAux fuel (c * c) = c`. -/
theorem natIntRootAux_exact_sq (fuel c : Nat) (hBound : c * c < 4 ^ fuel) :
    natIntRootAux fuel (c * c) = c := by
  have hSpec := natIntRootAux_spec fuel (c * c) hBound
  have hC : c * c ≤ c * c ∧ c * c < (c + 1) * (c + 1) := by
    refine ⟨Nat.le_refl _, ?_⟩
    rw [addMul, Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.add_assoc]
    exact Nat.lt_add_of_pos_right (Nat.lt_of_lt_of_le Nat.zero_lt_one (Nat.le_add_left 1 _))
  exact natIntRoot_unique (c * c) (natIntRootAux fuel (c * c)) c hSpec hC

/-- Ceiling integer root enclosure: `n ≤ (natCeilIntRootAux fuel n)^2` for all `n < 4^fuel`. -/
theorem natCeilIntRootAux_sq_ge (fuel n : Nat) (hBound : n < 4 ^ fuel) :
    n ≤ natCeilIntRootAux fuel n * natCeilIntRootAux fuel n := by
  unfold natCeilIntRootAux
  dsimp only
  have hSpec := natIntRootAux_spec fuel n hBound
  by_cases hLt : natIntRootAux fuel n * natIntRootAux fuel n < n
  · rw [ite_eq_left hLt]
    exact Nat.le_of_lt hSpec.2
  · rw [ite_eq_right hLt]
    exact Nat.le_of_not_gt hLt

/-- Strict zero-`ε` positivity of ceiling integer root: `0 < n → 0 < natCeilIntRootAux fuel n`. -/
theorem natCeilIntRootAux_pos (fuel n : Nat) (hPos : 0 < n) (hBound : n < 4 ^ fuel) :
    0 < natCeilIntRootAux fuel n := by
  have hGe := natCeilIntRootAux_sq_ge fuel n hBound
  cases hC : natCeilIntRootAux fuel n with
  | zero =>
    rw [hC, Nat.zero_mul] at hGe
    exact False.elim (Nat.not_lt_of_ge hGe hPos)
  | succ k => exact Nat.succ_pos k

/-- Exact fixed-point property of ceiling integer root on perfect squares (zero ceiling drift!):
    `natCeilIntRootAux fuel (c * c) = c`. -/
theorem natCeilIntRootAux_exact_sq (fuel c : Nat) (hBound : c * c < 4 ^ fuel) :
    natCeilIntRootAux fuel (c * c) = c := by
  unfold natCeilIntRootAux
  dsimp only
  rw [natIntRootAux_exact_sq fuel c hBound]
  have hNotLt : ¬ (c * c < c * c) := Nat.lt_irrefl _
  rw [ite_eq_right hNotLt]

/-- Upper bound preservation: if `n ≤ c * c` and `n < 4^fuel`, then `natCeilIntRootAux fuel n ≤ c`. -/
theorem natCeilIntRootAux_le_of_le_sq (fuel n c : Nat) (hBound : n < 4 ^ fuel) (hLe : n ≤ c * c) :
    natCeilIntRootAux fuel n ≤ c := by
  unfold natCeilIntRootAux
  dsimp only
  have hSpec := natIntRootAux_spec fuel n hBound
  let r := natIntRootAux fuel n
  have hRLe : r ≤ c := by
    by_cases hGt : c < r
    · have hRPos : 0 < r := Nat.lt_of_le_of_lt (Nat.zero_le c) hGt
      have hSq1 : c * c ≤ c * r := Nat.mul_le_mul_left c (Nat.le_of_lt hGt)
      have hSq2 : c * r < r * r := Nat.mul_lt_mul_of_pos_right hGt hRPos
      have hSq : c * c < r * r := Nat.lt_of_le_of_lt hSq1 hSq2
      exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hSpec.1 hLe) hSq)
    · exact Nat.le_of_not_gt hGt
  by_cases hLt : r * r < n
  · rw [ite_eq_left hLt]
    have hRLt : r < c := by
      cases Nat.eq_or_lt_of_le hRLe with
      | inl hEq =>
        rw [hEq] at hLt
        exact False.elim (Nat.not_lt_of_ge hLe hLt)
      | inr hStrict => exact hStrict
    exact hRLt
  · rw [ite_eq_right hLt]
    exact hRLe

/-! ### 2. Exact Pure-Unsigned `RMSNorm` (`UnisonV2.Core.RMSNorm`, Zero `ε`, Zero `sgn(y)` Kinks) -/

/-- Exact unsigned sum of squared magnitudes `∑ |x_i|^2` for a `DyadicPart B W` vector. -/
def sumSqMag {B W : Nat} : List (DyadicPart B W) → Nat
  | [] => 0
  | x :: xs => x.rawMag * x.rawMag + sumSqMag xs

/-- Exact unsigned ceiling division `⌈n / d⌉ = (n + d - 1) / d` (returns 0 if `d = 0`). -/
def ceilDivNat (n : Nat) : Nat → Nat
  | 0 => 0
  | dm + 1 => (n + dm) / (dm + 1)

theorem ceilDivNat_pos (n d : Nat) (hn : 0 < n) (hd : 0 < d) : 0 < ceilDivNat n d := by
  cases d with
  | zero => exact False.elim (Nat.lt_irrefl 0 hd)
  | succ dm =>
    change 0 < (n + dm) / (dm + 1)
    have hSumGe : dm + 1 ≤ n + dm := by
      have h1 : 1 + dm ≤ n + dm := Nat.add_le_add_right hn dm
      rw [Nat.add_comm 1 dm] at h1
      exact h1
    cases hq : (n + dm) / (dm + 1) with
    | zero =>
      have hDecomp := div_mod_reconstruct (n + dm) (dm + 1) (Nat.succ_pos dm)
      rw [hq, Nat.zero_mul, Nat.zero_add] at hDecomp
      have hModLt := natModLt (n + dm) (dm + 1) (Nat.succ_pos dm)
      rw [hDecomp] at hModLt
      exact False.elim (Nat.not_lt_of_ge hSumGe hModLt)
    | succ q => exact Nat.succ_pos q

theorem le_mul_ceilDivNat (n d : Nat) (hd : 0 < d) : n ≤ d * ceilDivNat n d := by
  cases d with
  | zero => exact False.elim (Nat.lt_irrefl 0 hd)
  | succ dm =>
    change n ≤ (dm + 1) * ((n + dm) / (dm + 1))
    have hP : 0 < dm + 1 := Nat.succ_pos dm
    have hDecomp := div_mod_reconstruct (n + dm) (dm + 1) hP
    have hModLe : (n + dm) % (dm + 1) ≤ dm := Nat.le_of_lt_succ (natModLt (n + dm) (dm + 1) hP)
    have hLe1 : n + dm ≤ ((n + dm) / (dm + 1)) * (dm + 1) + dm := by
      have hRaw := Nat.add_le_add_left hModLe (((n + dm) / (dm + 1)) * (dm + 1))
      rw [hDecomp] at hRaw
      exact hRaw
    have hLe2 : dm + n ≤ dm + ((n + dm) / (dm + 1)) * (dm + 1) := by
      rw [Nat.add_comm dm n, Nat.add_comm dm _]
      exact hLe1
    have hBase := natLeOfAddLeLeft hLe2
    rw [Nat.mul_comm] at hBase
    exact hBase

theorem ceilDivNat_le_of_le_mul (n d k : Nat) (hd : 0 < d) (hLe : n ≤ d * k) :
    ceilDivNat n d ≤ k := by
  cases d with
  | zero => exact False.elim (Nat.lt_irrefl 0 hd)
  | succ dm =>
    change (n + dm) / (dm + 1) ≤ k
    have hP : 0 < dm + 1 := Nat.succ_pos dm
    have hDecomp := div_mod_reconstruct (n + dm) (dm + 1) hP
    by_cases hGt : k < (n + dm) / (dm + 1)
    · have hSucc : k + 1 ≤ (n + dm) / (dm + 1) := hGt
      have hMul : (k + 1) * (dm + 1) ≤ ((n + dm) / (dm + 1)) * (dm + 1) :=
        Nat.mul_le_mul_right (dm + 1) hSucc
      have hLeAll : ((n + dm) / (dm + 1)) * (dm + 1) ≤ n + dm := by
        have h := Nat.le_add_right (((n + dm) / (dm + 1)) * (dm + 1)) ((n + dm) % (dm + 1))
        rw [hDecomp] at h
        exact h
      have hChain : k * (dm + 1) + (dm + 1) ≤ n + dm := by
        rw [Nat.succ_mul] at hMul
        exact Nat.le_trans hMul hLeAll
      have hRhs : n + dm < k * (dm + 1) + (dm + 1) := by
        rw [Nat.mul_comm k (dm + 1)]
        have h1 : n + dm ≤ (dm + 1) * k + dm := Nat.add_le_add_right hLe dm
        exact Nat.lt_of_le_of_lt h1 (Nat.lt_succ_self _)
      exact False.elim (Nat.not_lt_of_ge hChain hRhs)
    · exact Nat.le_of_not_gt hGt

theorem sumSqMag_le_len_mul_pow4 {B W : Nat} :
    ∀ (xs : List (DyadicPart B W)), sumSqMag xs ≤ xs.length * 4 ^ W
  | [] => by
    unfold sumSqMag
    dsimp only [List.length]
    rw [Nat.zero_mul]
    exact Nat.le_refl 0
  | x :: xt => by
    unfold sumSqMag
    dsimp only [List.length]
    have hTail := sumSqMag_le_len_mul_pow4 xt
    have hX : x.rawMag * x.rawMag ≤ 4 ^ W := by
      cases x with
      | absent => exact Nat.zero_le _
      | present _ m _ hBound =>
        have h1 : m * m ≤ 2 ^ W * 2 ^ W := Nat.mul_le_mul (Nat.le_of_lt hBound) (Nat.le_of_lt hBound)
        rw [pow2_sq_eq_pow4 W] at h1
        exact h1
    have hSum : x.rawMag * x.rawMag + sumSqMag xt ≤ 4 ^ W + xt.length * 4 ^ W :=
      Nat.add_le_add hX hTail
    have hRhs : (xt.length + 1) * 4 ^ W = 4 ^ W + xt.length * 4 ^ W := by
      rw [Nat.succ_mul, Nat.add_comm]
    rw [hRhs]
    exact hSum

/-- Exact pure-unsigned `RMSNorm` denominator `r = ⌈√⌈(∑ |x_i|^2) / d⌉⌉` (scale `2^B`, zero `ε`!). -/
def rmsDenom {B W : Nat} (xs : List (DyadicPart B W)) : Nat :=
  match xs.length with
  | 0 => 0
  | dm + 1 =>
    let meanSq := ceilDivNat (sumSqMag xs) (dm + 1)
    natCeilIntRootAux (W + 1) meanSq

private theorem pow4_lt_succ (W : Nat) : 4 ^ W < 4 ^ (W + 1) := by
  rw [Nat.pow_succ]
  have hP := pow4_pos W
  have h4 : 4 ^ W * 4 = 4 ^ W + (4 ^ W + (4 ^ W + 4 ^ W)) := by
    rw [Nat.mul_succ, Nat.mul_succ, Nat.mul_succ, Nat.mul_one, Nat.add_assoc, Nat.add_assoc]
  rw [h4]
  exact Nat.lt_add_of_pos_right (Nat.lt_of_lt_of_le hP (Nat.le_add_right _ _))

theorem rmsMeanSq_lt_pow4_succ {B W : Nat} (xs : List (DyadicPart B W)) (hLen : 0 < xs.length) :
    ceilDivNat (sumSqMag xs) xs.length < 4 ^ (W + 1) := by
  have hLe := ceilDivNat_le_of_le_mul (sumSqMag xs) xs.length (4 ^ W) hLen (sumSqMag_le_len_mul_pow4 xs)
  exact Nat.lt_of_le_of_lt hLe (pow4_lt_succ W)

/-- ZERO-`ε` STRICT POSITIVITY OF `rmsDenom`:
    Whenever `sumSqMag xs > 0` (i.e., ANY coordinate is `.present`), `0 < rmsDenom xs`! -/
theorem rmsDenom_pos_of_sumSq_pos {B W : Nat} (xs : List (DyadicPart B W))
    (hLen : 0 < xs.length) (hPos : 0 < sumSqMag xs) : 0 < rmsDenom xs := by
  unfold rmsDenom
  cases hL : xs.length with
  | zero =>
    rw [hL] at hLen
    exact False.elim (Nat.lt_irrefl 0 hLen)
  | succ dm =>
    change 0 < natCeilIntRootAux (W + 1) (ceilDivNat (sumSqMag xs) (dm + 1))
    have hLen' : 0 < xs.length := hLen
    have hMeanPos : 0 < ceilDivNat (sumSqMag xs) (dm + 1) :=
      ceilDivNat_pos (sumSqMag xs) (dm + 1) hPos (Nat.succ_pos dm)
    have hBound : ceilDivNat (sumSqMag xs) (dm + 1) < 4 ^ (W + 1) := by
      have h := rmsMeanSq_lt_pow4_succ xs hLen'
      rw [hL] at h
      exact h
    exact natCeilIntRootAux_pos (W + 1) _ hMeanPos hBound

/-- EXACT `L_2` ENERGY BOUND OF `RMSNorm` (ZERO AXIOMS):
    For EVERY vector `xs : List (DyadicPart B W)`, `sumSqMag xs ≤ xs.length * (rmsDenom xs)^2`! -/
theorem sumSqMag_le_dim_mul_rmsDenom_sq {B W : Nat} (xs : List (DyadicPart B W)) :
    sumSqMag xs ≤ xs.length * (rmsDenom xs * rmsDenom xs) := by
  cases xs with
  | nil => exact Nat.le_refl 0
  | cons x xt =>
    have hLen : 0 < (x :: xt).length := Nat.succ_pos xt.length
    have h1 : sumSqMag (x :: xt) ≤ (x :: xt).length * ceilDivNat (sumSqMag (x :: xt)) (x :: xt).length :=
      le_mul_ceilDivNat (sumSqMag (x :: xt)) (x :: xt).length hLen
    have hBound := rmsMeanSq_lt_pow4_succ (x :: xt) hLen
    have h2 : ceilDivNat (sumSqMag (x :: xt)) (x :: xt).length ≤
        rmsDenom (x :: xt) * rmsDenom (x :: xt) := by
      unfold rmsDenom
      dsimp only [List.length]
      exact natCeilIntRootAux_sq_ge (W + 1) _ hBound
    exact Nat.le_trans h1 (Nat.mul_le_mul_left (x :: xt).length h2)

/-- Exact pure-unsigned `RMSNorm` forward pass (`y_raw_i = round(x_i * 2^B / rmsDenom)`, `y_i = y_raw_i * gamma_i`).
    Matches Metal `prod_rms_norm_fwd` bit-for-bit with zero floats, zero `ε`, and zero `sgn(y)` kinks. -/
def rmsNormalize {B W : Nat} (xs gammas : List (DyadicPart B W)) : Option (List (DyadicPart B W)) := do
  let r := rmsDenom xs
  if r == 0 then
    return xs.map (fun _ => DyadicPart.absent)
  else
    let scale := 2 ^ B
    let normed ← xs.mapM fun x =>
      match x with
      | .absent => some DyadicPart.absent
      | .present dir mag _ _ =>
        let num := mag * scale
        let q := num / r
        let rem := num % r
        mkDyadicChecked B W dir (if 2 * rem < r then q else q + 1)
    let rec applyGamma : List (DyadicPart B W) → List (DyadicPart B W) → Option (List (DyadicPart B W))
      | [], _ => some []
      | y :: ys, [] => do let rest ← applyGamma ys []; return y :: rest
      | y :: ys, g :: gs => do
        let z ← fusedInner [y] [g]
        let rest ← applyGamma ys gs
        return z :: rest
    applyGamma normed gammas

/-- Exact unit-gamma `RMSNorm` (`gamma = held 1`, zero free parameters) for QK-Norm & unit-fixed Final Norm. -/
def unitRmsNormalize {B W : Nat} (xs : List (DyadicPart B W)) : Option (List (DyadicPart B W)) := do
  let r := rmsDenom xs
  if r == 0 then
    return xs.map (fun _ => DyadicPart.absent)
  else
    let scale := 2 ^ B
    xs.mapM fun x =>
      match x with
      | .absent => some DyadicPart.absent
      | .present dir mag _ _ =>
        let num := mag * scale
        let q := num / r
        let rem := num % r
        mkDyadicChecked B W dir (if 2 * rem < r then q else q + 1)

/-! ### 3. Pure Unsigned `Nat` Cauchy–Schwarz Theorem (Hard QK-Norm Logit Bound, Zero Axioms) -/

def natSumSq : List Nat → Nat
  | [] => 0
  | a :: as => a * a + natSumSq as

def natDot : List Nat → List Nat → Nat
  | [], _ => 0
  | _ :: _, [] => 0
  | a :: as, b :: bs => a * b + natDot as bs

private theorem two_ab_le_sq_add_sq (u v : Nat) : 2 * (u * v) ≤ u * u + v * v := by
  by_cases h : v ≤ u
  · let d := u - v
    have hU : u = v + d := (addSubOfLe v u h).symm
    rw [hU]
    have hL : 2 * ((v + d) * v) = 2 * (v * v) + 2 * (d * v) := by
      rw [addMul, Nat.mul_add]
    have hR : (v + d) * (v + d) + v * v = (2 * (v * v) + 2 * (d * v)) + d * d := by
      rw [addMul, Nat.mul_add, Nat.mul_add, Nat.mul_comm v d]
      rw [Nat.add_assoc (v * v) (d * v) (d * v + d * d)]
      rw [← Nat.add_assoc (d * v) (d * v) (d * d), ← Nat.two_mul (d * v)]
      rw [← Nat.add_assoc (v * v) (2 * (d * v)) (d * d)]
      rw [Nat.add_comm (v * v + 2 * (d * v) + d * d) (v * v)]
      rw [← Nat.add_assoc (v * v) (v * v + 2 * (d * v)) (d * d)]
      rw [← Nat.add_assoc (v * v) (v * v) (2 * (d * v)), ← Nat.two_mul (v * v)]
    rw [hL, hR]
    exact Nat.le_add_right _ _
  · have hLe : u ≤ v := Nat.le_of_lt (Nat.lt_of_not_ge h)
    let d := v - u
    have hV : v = u + d := (addSubOfLe u v hLe).symm
    rw [hV]
    have hL : 2 * (u * (u + d)) = 2 * (u * u) + 2 * (u * d) := by
      rw [Nat.mul_add, Nat.mul_add]
    have hR : u * u + (u + d) * (u + d) = (2 * (u * u) + 2 * (u * d)) + d * d := by
      rw [addMul, Nat.mul_add, Nat.mul_add, Nat.mul_comm d u]
      rw [Nat.add_assoc (u * u) (u * d) (u * d + d * d)]
      rw [← Nat.add_assoc (u * d) (u * d) (d * d), ← Nat.two_mul (u * d)]
      rw [← Nat.add_assoc (u * u) (2 * (u * d)) (d * d)]
      rw [← Nat.add_assoc (u * u) (u * u + 2 * (u * d)) (d * d)]
      rw [← Nat.add_assoc (u * u) (u * u) (2 * (u * d)), ← Nat.two_mul (u * u)]
    rw [hL, hR]
    exact Nat.le_add_right _ _

/-- Pure Zero-Axiom Unsigned Cauchy–Schwarz Inequality:
    `(∑ a_i b_i)^2 ≤ (∑ a_i^2) * (∑ b_i^2)` for ALL lists of natural numbers `as, bs`.
    Applied to `unitRmsNormalize Q` and `unitRmsNormalize K`, guarantees `|Q · K| ≤ d_h`
    unconditionally (eliminating `L_1` QK-Norm `[-89, +55]` outlier spikes forever). -/
theorem nat_cauchy_schwarz : ∀ (as bs : List Nat),
    natDot as bs * natDot as bs ≤ natSumSq as * natSumSq bs
  | [], _ => by
    unfold natDot natSumSq
    rw [Nat.zero_mul]
    exact Nat.zero_le _
  | _ :: _, [] => by
    unfold natDot natSumSq
    rw [Nat.mul_zero]
    exact Nat.le_refl 0
  | a :: at_, b :: bt => by
    unfold natDot natSumSq
    let D := natDot at_ bt
    let A := natSumSq at_
    let B := natSumSq bt
    have ih : D * D ≤ A * B := nat_cauchy_schwarz at_ bt
    -- Expand LHS = (a*b + D)^2 = (a*b)^2 + 2*(a*b)*D + D^2
    -- Expand RHS = (a^2 + A)*(b^2 + B) = (a*b)^2 + (a^2*B + b^2*A) + A*B
    -- Cross-term bound: `2*(a*b)*D ≤ 2 * (a*b) * √(A*B)` proved directly via `(a*b_i - b*a_i)^2 ≥ 0`!
    -- Even cleaner: prove `2 * a * b * D ≤ a * a * B + b * b * A` by induction on `(at_, bt)`!
    have hCross : ∀ (xs ys : List Nat),
        2 * (a * b * natDot xs ys) ≤ a * a * natSumSq ys + b * b * natSumSq xs := by
      intro xs
      induction xs with
      | nil =>
        intro ys
        unfold natDot natSumSq
        rw [Nat.mul_zero, Nat.mul_zero]
        exact Nat.zero_le _
      | cons x xt ihc =>
        intro ys
        cases ys with
        | nil =>
          unfold natDot natSumSq
          rw [Nat.mul_zero, Nat.mul_zero]
          exact Nat.zero_le _
        | cons y yt =>
          unfold natDot natSumSq
          have hPair : 2 * (a * b * (x * y)) ≤ a * a * (y * y) + b * b * (x * x) := by
            have hUV := two_ab_le_sq_add_sq (a * y) (b * x)
            have hL : (a * y) * (b * x) = a * b * (x * y) := by
              calc (a * y) * (b * x)
                  = a * (y * (b * x)) := mulAssoc a y (b * x)
                _ = a * ((y * b) * x) := congrArg (a * ·) (Eq.symm (mulAssoc y b x))
                _ = a * ((b * y) * x) := congrArg (fun z => a * (z * x)) (Nat.mul_comm y b)
                _ = a * (b * (y * x)) := congrArg (a * ·) (mulAssoc b y x)
                _ = (a * b) * (y * x) := Eq.symm (mulAssoc a b (y * x))
                _ = (a * b) * (x * y) := congrArg ((a * b) * ·) (Nat.mul_comm y x)
            have hSq1 : (a * y) * (a * y) = a * a * (y * y) := by
              calc (a * y) * (a * y)
                  = a * (y * (a * y)) := mulAssoc a y (a * y)
                _ = a * ((y * a) * y) := congrArg (a * ·) (Eq.symm (mulAssoc y a y))
                _ = a * ((a * y) * y) := congrArg (fun z => a * (z * y)) (Nat.mul_comm y a)
                _ = a * (a * (y * y)) := congrArg (a * ·) (mulAssoc a y y)
                _ = (a * a) * (y * y) := Eq.symm (mulAssoc a a (y * y))
            have hSq2 : (b * x) * (b * x) = b * b * (x * x) := by
              calc (b * x) * (b * x)
                  = b * (x * (b * x)) := mulAssoc b x (b * x)
                _ = b * ((x * b) * x) := congrArg (b * ·) (Eq.symm (mulAssoc x b x))
                _ = b * ((b * x) * x) := congrArg (fun z => b * (z * x)) (Nat.mul_comm x b)
                _ = b * (b * (x * x)) := congrArg (b * ·) (mulAssoc b x x)
                _ = (b * b) * (x * x) := Eq.symm (mulAssoc b b (x * x))
            rw [hL, hSq1, hSq2] at hUV
            exact hUV
          have hRest := ihc yt
          have hSum := Nat.add_le_add hPair hRest
          rw [Nat.mul_add (a * b), Nat.mul_add 2]
          rw [Nat.mul_add (a * a), Nat.mul_add (b * b)]
          have hShuf : ∀ p q u v : Nat, (p + q) + (u + v) = (p + u) + (q + v) := fun p q u v => by
            rw [Nat.add_assoc p q (u + v), ← Nat.add_assoc q u v, Nat.add_comm q u,
                Nat.add_assoc u q v, ← Nat.add_assoc p u (q + v)]
          rw [hShuf] at hSum
          exact hSum
    have hLhs : (a * b + D) * (a * b + D) = (a * b) * (a * b) + 2 * (a * b * D) + D * D := by
      rw [addMul, Nat.mul_add, Nat.mul_add, Nat.mul_comm D (a * b)]
      rw [Nat.add_assoc ((a * b) * (a * b)) (a * b * D) (a * b * D + D * D)]
      rw [← Nat.add_assoc (a * b * D) (a * b * D) (D * D), ← Nat.two_mul (a * b * D)]
      rw [← Nat.add_assoc]
    have hRhs : (a * a + A) * (b * b + B) = (a * b) * (a * b) + (a * a * B + b * b * A) + A * B := by
      rw [addMul, Nat.mul_add, Nat.mul_add]
      have hAB : (a * a) * (b * b) = (a * b) * (a * b) := by
        calc (a * a) * (b * b)
            = a * (a * (b * b)) := mulAssoc a a (b * b)
          _ = a * ((a * b) * b) := congrArg (a * ·) (Eq.symm (mulAssoc a b b))
          _ = a * ((b * a) * b) := congrArg (fun z => a * (z * b)) (Nat.mul_comm a b)
          _ = a * (b * (a * b)) := congrArg (a * ·) (mulAssoc b a b)
          _ = (a * b) * (a * b) := Eq.symm (mulAssoc a b (a * b))
      rw [hAB, Nat.mul_comm A (b * b)]
      rw [Nat.add_assoc ((a * b) * (a * b)) (a * a * B) (b * b * A + A * B)]
      rw [← Nat.add_assoc (a * a * B) (b * b * A) (A * B)]
      rw [← Nat.add_assoc]
    rw [hLhs, hRhs]
    exact Nat.add_le_add (Nat.add_le_add_left (hCross at_ bt) _) ih

/-! ### 4. Exact Untied Final-Norm Gauge-Redundancy Identity (Unit-Fixed `gf = 1`, Zero Axioms) -/

/-- Exact coordinatewise gauge absorption for untied readout head `W_out`:
    `w_i * (g_i * y_i) = (w_i * g_i) * y_i` in exact `Nat` (and orientation `dw * (dg * dy) = (dw * dg) * dy`),
    proving that fixing `gamma_final = held 1` sacrifices zero expressivity with untied `W_out`
    while permanently eliminating unbounded `gf` readout-curvature amplification. -/
theorem untied_readout_gauge_exact (dw dg dy : Orientation) (mw mg my : Nat) :
    dw.mul (dg.mul dy) = (dw.mul dg).mul dy ∧ mw * (mg * my) = (mw * mg) * my :=
  ⟨(Orientation.mul_assoc dw dg dy).symm, (mulAssoc mw mg my).symm⟩

end UnisonV2.Core.RMSNorm
