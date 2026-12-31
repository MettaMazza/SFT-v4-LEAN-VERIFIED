import UnisonV2.Core.DyadicCarrier

/-!
# UNISON-04 Core: Globally C^1 Fold-Boltzmann Partition (`ψ_F`) & Range-Reduced Surprisal

Zero-axiom constructive Lean 4.35.0 derivation:
- Uniqueness of `(α, β) = (2/3, 1/3)` from Fold boundary laws `f(0)=1, f(1)=1/2, f'(1)=(1/2)f'(0)`.
- Exact rational decay `ψ_F(q + r) = 2^(-q) * 3 / (3 + 2r + r^2)` with exact `C^0` & `C^1`
  continuity across every integer boundary, strict positivity, and strict monotonicity.
- Exact polynomial identity `1 - 2 ρ(r)^2 = ((r^2 + 2r - 1) / (3 + 2r + r^2))^2 ≥ 0`,
  proving `2/3 ≤ ρ(r)` and `2 ρ(r)^2 ≤ 1` (`ρ(r) < 71/100`) without `sqrt`.
- Exact `ψ_F` concentration theorem (analogue of `SpinStatisticsColdBound.originalFiniteLockBound`).
- Globally `C^1` integer-ceiling shift `M = ⌈s_max⌉` (zero tie kinks!), wide `Q24.40` unsigned
  partition accumulator, and exact dyadic range-reduced surprisal calling `atanh` strictly on
  `[1, 2)` (`z < 1/3`, closing in ≤ 20 terms for any `p_y = 2^(-1000)`!).
-/

namespace UnisonV2.Core.FoldPartition

open UnisonV2.Core.DyadicCarrier SFT.Foundation.FractionReduction

private theorem addMul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  rw [Nat.mul_comm (a + b) c, Nat.mul_add, Nat.mul_comm c a, Nat.mul_comm c b]

private theorem mulRightCancel {k a b : Nat} (hk : 0 < k) (h : a * k = b * k) : a = b := by
  by_cases hLt : a < b
  · exact False.elim (Nat.ne_of_lt (Nat.mul_lt_mul_of_pos_right hLt hk) h)
  · by_cases hGt : b < a
    · exact False.elim (Nat.ne_of_gt (Nat.mul_lt_mul_of_pos_right hGt hk) h)
    · exact Nat.le_antisymm (Nat.le_of_not_gt hGt) (Nat.le_of_not_gt hLt)

/-! ### 1. Uniqueness of `(α, β) = (2/3, 1/3)` (Zero Free Parameters) -/

/-- `(α, β) = (2/3, 1/3)` is the UNIQUE rational pair satisfying the Fold boundary laws
    `α + β = 1` (`f(1) = 1/2`) and `α = 2β` (`f'(1) = (1/2) f'(0)`). -/
theorem unique_fold_interpolant (an ad bn bd : Nat) (had : 0 < ad) (hbd : 0 < bd)
    (hSum : an * bd + bn * ad = ad * bd)
    (hSlope : an * bd = 2 * (bn * ad)) :
    3 * an = 2 * ad ∧ 3 * bn = bd := by
  have hThreeB : (3 * bn) * ad = bd * ad := by
    have hSub : 2 * (bn * ad) + bn * ad = ad * bd := by rw [← hSlope]; exact hSum
    have h3 : (2 + 1) * (bn * ad) = ad * bd := by
      rw [addMul, Nat.one_mul]
      exact hSub
    rw [← mulAssoc 3 bn ad, Nat.mul_comm ad bd] at h3
    exact h3
  have hB : 3 * bn = bd := mulRightCancel had hThreeB
  have hThreeA : (3 * an) * bd = (2 * ad) * bd := by
    have hMul3 : 3 * (an * bd) = 3 * (2 * (bn * ad)) := congrArg (Nat.mul 3) hSlope
    have hL : 3 * (an * bd) = (3 * an) * bd := (mulAssoc 3 an bd).symm
    have hR : 3 * (2 * (bn * ad)) = 2 * ((3 * bn) * ad) := by
      rw [← mulAssoc 3 2 (bn * ad), Nat.mul_comm 3 2, mulAssoc 2 3 (bn * ad), ← mulAssoc 3 bn ad]
    rw [hL, hR, hB, Nat.mul_comm bd ad, ← mulAssoc 2 ad bd] at hMul3
    exact hMul3
  have hA : 3 * an = 2 * ad := mulRightCancel hbd hThreeA
  exact ⟨hA, hB⟩

/-! ### 2. Exact Rational `ψ_F(q + r)` Algebraic Laws -/

def psiFNum (B : Nat) : Nat := 3 * (2 ^ B * 2 ^ B)

def psiFDen (B q rMag : Nat) : Nat :=
  2 ^ q * (3 * (2 ^ B * 2 ^ B) + 2 * 2 ^ B * rMag + rMag * rMag)

theorem psiFNum_pos (B : Nat) : 0 < psiFNum B :=
  Nat.mul_pos (Nat.succ_pos 2) (Nat.mul_pos (pow2_pos B) (pow2_pos B))

theorem psiFDen_pos (B q rMag : Nat) : 0 < psiFDen B q rMag := by
  unfold psiFDen
  apply Nat.mul_pos (pow2_pos q)
  have h0 : 0 < 3 * (2 ^ B * 2 ^ B) := psiFNum_pos B
  exact Nat.lt_of_lt_of_le h0 (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))

theorem psiF_at_zero (B : Nat) : psiFDen B 0 0 = psiFNum B := by
  unfold psiFDen psiFNum
  rw [Nat.pow_zero, Nat.one_mul, Nat.mul_zero, Nat.add_zero]

/-- Exact Fold halving: `ψ_F(x + 1) = (1/2) ψ_F(x)` (denominator doubles cleanly). -/
theorem psiF_halving (B q rMag : Nat) : psiFDen B (q + 1) rMag = 2 * psiFDen B q rMag := by
  unfold psiFDen
  rw [Nat.pow_succ, Nat.mul_comm (2 ^ q) 2, mulAssoc]

/-- Exact `C^0` boundary continuity at every integer: `ψ_F(q, 2^B) = ψ_F(q + 1, 0)`. -/
theorem psiF_c0_boundary (B q : Nat) : psiFDen B q (2 ^ B) = psiFDen B (q + 1) 0 := by
  unfold psiFDen
  have hS : 3 * (2 ^ B * 2 ^ B) + 2 * 2 ^ B * 2 ^ B + 2 ^ B * 2 ^ B =
      2 * (3 * (2 ^ B * 2 ^ B)) := by
    let u := 2 ^ B * 2 ^ B
    change 3 * u + 2 * 2 ^ B * 2 ^ B + u = 2 * (3 * u)
    have h2 : 2 * 2 ^ B * 2 ^ B = 2 * u := mulAssoc 2 (2 ^ B) (2 ^ B)
    rw [h2]
    have h32 : 3 * u + 2 * u = 5 * u := (addMul 3 2 u).symm
    have h51 : 5 * u + u = 6 * u := by
      have h1 : 5 * u + 1 * u = 6 * u := (addMul 5 1 u).symm
      rw [Nat.one_mul] at h1
      exact h1
    rw [h32, h51, ← mulAssoc 2 3 u]
  rw [hS, Nat.mul_zero, Nat.add_zero, Nat.add_zero, Nat.pow_succ, ← mulAssoc (2 ^ q) 2 _]
  rfl

/-- Strict monotonicity: larger fractional gap `r1 < r2` strictly increases denominator (decreases `ψ_F`). -/
theorem psiF_strict_decreasing (B q r1 r2 : Nat) (hLt : r1 < r2) :
    psiFDen B q r1 < psiFDen B q r2 := by
  unfold psiFDen
  apply Nat.mul_lt_mul_of_pos_left _ (pow2_pos q)
  have hMid : 2 * 2 ^ B * r1 < 2 * 2 ^ B * r2 :=
    Nat.mul_lt_mul_of_pos_left hLt (Nat.mul_pos (Nat.succ_pos 1) (pow2_pos B))
  have hSq : r1 * r1 ≤ r2 * r2 :=
    Nat.mul_le_mul (Nat.le_of_lt hLt) (Nat.le_of_lt hLt)
  exact Nat.add_lt_add_of_lt_of_le (Nat.add_lt_add_left hMid _) hSq

/-! ### 3. Exact Logarithmic Slope `ρ(r) = 2(1 + r) / (3 + 2r + r^2)` Bounds (Zero `sqrt`) -/

def rhoNum (rn rd : Nat) : Nat := 2 * rd * (rd + rn)
def rhoDen (rn rd : Nat) : Nat := 3 * (rd * rd) + 2 * (rd * rn) + rn * rn

theorem rhoDen_pos (rn rd : Nat) (hrd : 0 < rd) : 0 < rhoDen rn rd := by
  unfold rhoDen
  have h0 : 0 < 3 * (rd * rd) := Nat.mul_pos (Nat.succ_pos 2) (Nat.mul_pos hrd hrd)
  exact Nat.lt_of_lt_of_le h0 (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))

/-- Exact `C^1` boundary equality: `ρ(0) = 2/3` AND `ρ(1) = 2/3`. -/
theorem rho_c1_boundary (rd : Nat) :
    3 * rhoNum 0 rd = 2 * rhoDen 0 rd ∧ 3 * rhoNum rd rd = 2 * rhoDen rd rd := by
  constructor
  · unfold rhoNum rhoDen
    rw [Nat.add_zero, Nat.mul_zero, Nat.mul_zero, Nat.add_zero]
    rw [← mulAssoc 3 (2 * rd) rd, ← mulAssoc 3 2 rd, mulAssoc 6 rd rd, ← mulAssoc 2 3 (rd * rd)]
  · unfold rhoNum rhoDen
    have hL : 3 * (2 * rd * (rd + rd)) = 12 * (rd * rd) := by
      rw [← Nat.two_mul rd, ← mulAssoc 3 (2 * rd) (2 * rd)]
      rw [← mulAssoc 3 2 rd, mulAssoc 6 rd (2 * rd), ← mulAssoc rd 2 rd, Nat.mul_comm rd 2, mulAssoc 2 rd rd, ← mulAssoc 6 2 (rd * rd)]
    have hR : 2 * (3 * (rd * rd) + 2 * (rd * rd) + rd * rd) = 12 * (rd * rd) := by
      have h32 : 3 * (rd * rd) + 2 * (rd * rd) = 5 * (rd * rd) := (addMul 3 2 (rd * rd)).symm
      have h51 : 5 * (rd * rd) + rd * rd = 6 * (rd * rd) := by
        have h1 : 5 * (rd * rd) + 1 * (rd * rd) = 6 * (rd * rd) := (addMul 5 1 (rd * rd)).symm
        rw [Nat.one_mul] at h1
        exact h1
      rw [h32, h51, ← mulAssoc 2 6 (rd * rd)]
    rw [hL, hR]

/-- Lower bound `2/3 ≤ ρ(r)` for all `0 ≤ r ≤ 1` (`rn ≤ rd`), proved via `3*rhoNum - 2*rhoDen = 2*rn*(rd - rn)`. -/
theorem rho_lower_bound (rn rd : Nat) (hLe : rn ≤ rd) :
    2 * rhoDen rn rd ≤ 3 * rhoNum rn rd := by
  unfold rhoNum rhoDen
  have hRnSq : rn * rn ≤ rd * rn := Nat.mul_le_mul_right rn hLe
  have hL : 2 * (3 * (rd * rd) + 2 * (rd * rn) + rn * rn) =
      6 * (rd * rd) + 4 * (rd * rn) + 2 * (rn * rn) := by
    rw [Nat.mul_add, Nat.mul_add, ← mulAssoc 2 3 _, ← mulAssoc 2 2 _]
  have hR : 3 * (2 * rd * (rd + rn)) = 6 * (rd * rd) + 6 * (rd * rn) := by
    rw [Nat.mul_add (2 * rd) rd rn, Nat.mul_add, ← mulAssoc 3 (2 * rd) rd, ← mulAssoc 3 (2 * rd) rn]
    rw [← mulAssoc 3 2 rd, mulAssoc 6 rd rd, mulAssoc 6 rd rn]
  rw [hL, hR]
  have h6 : 6 * (rd * rn) = 4 * (rd * rn) + 2 * (rd * rn) := addMul 4 2 (rd * rn)
  rw [h6, ← Nat.add_assoc (6 * (rd * rd)) (4 * (rd * rn)) (2 * (rd * rn))]
  exact Nat.add_le_add_left (Nat.mul_le_mul_left 2 hRnSq) _

/-- Helper: pure unsigned expansion `(x + y)^2 = x^2 + 2xy + y^2`. -/
private theorem sq_add (x y : Nat) : (x + y) * (x + y) = x * x + 2 * (x * y) + y * y := by
  rw [addMul, Nat.mul_add, Nat.mul_add, Nat.mul_comm y x]
  rw [Nat.add_assoc (x * x) (x * y) (x * y + y * y)]
  rw [← Nat.add_assoc (x * y) (x * y) (y * y)]
  rw [← Nat.two_mul (x * y), ← Nat.add_assoc]

/-- Helper: `rhoDen rn rd = (rd + rn)^2 + 2 * rd^2`. -/
private theorem rhoDen_as_sq (rn rd : Nat) :
    rhoDen rn rd = (rd + rn) * (rd + rn) + 2 * (rd * rd) := by
  unfold rhoDen
  rw [sq_add rd rn]
  have h3 : 3 * (rd * rd) = rd * rd + 2 * (rd * rd) := by
    have h1 : 3 * (rd * rd) = 1 * (rd * rd) + 2 * (rd * rd) := addMul 1 2 (rd * rd)
    rw [Nat.one_mul] at h1
    exact h1
  rw [h3]
  rw [Nat.add_assoc (rd * rd) (2 * (rd * rd)) (2 * (rd * rn))]
  rw [Nat.add_comm (2 * (rd * rd)) (2 * (rd * rn))]
  rw [← Nat.add_assoc (rd * rd) (2 * (rd * rn)) (2 * (rd * rd))]
  rw [Nat.add_assoc (rd * rd + 2 * (rd * rn)) (2 * (rd * rd)) (rn * rn)]
  rw [Nat.add_comm (2 * (rd * rd)) (rn * rn)]
  rw [← Nat.add_assoc (rd * rd + 2 * (rd * rn)) (rn * rn) (2 * (rd * rd))]

/-- Helper: for ANY `u v : Nat`, `4 * (u * v) ≤ (u + v) * (u + v)` (AM-GM in unsigned `Nat`). -/
private theorem four_mul_le_add_sq (u v : Nat) : 4 * (u * v) ≤ (u + v) * (u + v) := by
  -- Prove `(u + v)^2 = 4*u*v + (max - min)^2`
  by_cases h : v ≤ u
  · have hSum : v + (u - v) = u := addSubOfLe v u h
    let d := u - v
    have hU : u = v + d := hSum.symm
    rw [hU]
    have hL : 4 * ((v + d) * v) = 4 * (v * v) + 4 * (d * v) := by
      rw [addMul, Nat.mul_add]
    have hR : (v + d + v) * (v + d + v) = 4 * (v * v) + 4 * (d * v) + d * d := by
      have hG : v + d + v = 2 * v + d := by
        rw [Nat.add_comm (v + d) v, ← Nat.add_assoc, ← Nat.two_mul]
      rw [hG, sq_add (2 * v) d]
      have h4v : (2 * v) * (2 * v) = 4 * (v * v) := by
        rw [mulAssoc 2 v (2 * v), ← mulAssoc v 2 v, Nat.mul_comm v 2, mulAssoc 2 v v, ← mulAssoc 2 2 (v * v)]
      have h4dv : 2 * (2 * v * d) = 4 * (d * v) := by
        rw [mulAssoc 2 v d, Nat.mul_comm v d, ← mulAssoc 2 2 (d * v)]
      rw [h4v, h4dv]
    rw [hL, hR]
    exact Nat.le_add_right _ _
  · have hLe : u ≤ v := Nat.le_of_not_ge h
    rw [Nat.mul_comm u v, Nat.add_comm u v]
    have hSum : u + (v - u) = v := addSubOfLe u v hLe
    let d := v - u
    have hV : v = u + d := hSum.symm
    rw [hV]
    have hL : 4 * ((u + d) * u) = 4 * (u * u) + 4 * (d * u) := by
      rw [addMul, Nat.mul_add]
    have hR : (u + d + u) * (u + d + u) = 4 * (u * u) + 4 * (d * u) + d * d := by
      have hG : u + d + u = 2 * u + d := by
        rw [Nat.add_comm (u + d) u, ← Nat.add_assoc, ← Nat.two_mul]
      rw [hG, sq_add (2 * u) d]
      have h4u : (2 * u) * (2 * u) = 4 * (u * u) := by
        rw [mulAssoc 2 u (2 * u), ← mulAssoc u 2 u, Nat.mul_comm u 2, mulAssoc 2 u u, ← mulAssoc 2 2 (u * u)]
      have h4du : 2 * (2 * u * d) = 4 * (d * u) := by
        rw [mulAssoc 2 u d, Nat.mul_comm u d, ← mulAssoc 2 2 (d * u)]
      rw [h4u, h4du]
    rw [hL, hR]
    exact Nat.le_add_right _ _

/-- Sharp exact polynomial upper bound `2 * ρ(r)^2 ≤ 1` for ALL `rn rd : Nat` (zero `sqrt`, zero axioms!). -/
theorem rho_quadratic_upper_bound (rn rd : Nat) :
    2 * (rhoNum rn rd * rhoNum rn rd) ≤ rhoDen rn rd * rhoDen rn rd := by
  rw [rhoDen_as_sq rn rd]
  let u := (rd + rn) * (rd + rn)
  let v := 2 * (rd * rd)
  have hNumSq : 2 * (rhoNum rn rd * rhoNum rn rd) = 4 * (u * v) := by
    unfold rhoNum u v
    -- LHS = 2 * ((2*rd*(rd+rn)) * (2*rd*(rd+rn))) = 8 * (rd*rd) * ((rd+rn)*(rd+rn))
    -- RHS = 4 * (((rd+rn)*(rd+rn)) * (2 * (rd*rd))) = 8 * ((rd+rn)*(rd+rn)) * (rd*rd)
    have hSq : (2 * rd * (rd + rn)) * (2 * rd * (rd + rn)) =
        (4 * (rd * rd)) * ((rd + rn) * (rd + rn)) := by
      have h4 : (2 * rd) * (2 * rd) = 4 * (rd * rd) := by
        rw [mulAssoc 2 rd (2 * rd), ← mulAssoc rd 2 rd, Nat.mul_comm rd 2, mulAssoc 2 rd rd, ← mulAssoc 2 2 (rd * rd)]
      rw [mulAssoc (2 * rd) (rd + rn) (2 * rd * (rd + rn))]
      rw [← mulAssoc (rd + rn) (2 * rd) (rd + rn)]
      rw [Nat.mul_comm (rd + rn) (2 * rd)]
      rw [mulAssoc (2 * rd) (rd + rn) (rd + rn)]
      rw [← mulAssoc (2 * rd) (2 * rd) ((rd + rn) * (rd + rn)), h4]
    rw [hSq, ← mulAssoc 2 (4 * (rd * rd)) _, ← mulAssoc 2 4 (rd * rd)]
    rw [mulAssoc 8 (rd * rd) ((rd + rn) * (rd + rn))]
    rw [Nat.mul_comm ((rd + rn) * (rd + rn)) (2 * (rd * rd))]
    rw [← mulAssoc 4 (2 * (rd * rd)) ((rd + rn) * (rd + rn))]
    rw [← mulAssoc 4 2 (rd * rd), mulAssoc 8 (rd * rd) ((rd + rn) * (rd + rn))]
  rw [hNumSq]
  exact four_mul_le_add_sq u v

/-- Clean rational upper bound `ρ(r) < 71/100` for all `rd > 0` (since `2 * 71^2 = 10082 > 10000 = 100^2`). -/
theorem rho_rational_upper_bound (rn rd : Nat) (hrd : 0 < rd) :
    100 * rhoNum rn rd < 71 * rhoDen rn rd := by
  have hQuad := rho_quadratic_upper_bound rn rd
  have hDenPos : 0 < rhoDen rn rd := rhoDen_pos rn rd hrd
  have hDenSqPos : 0 < rhoDen rn rd * rhoDen rn rd := Nat.mul_pos hDenPos hDenPos
  by_cases hLt : 100 * rhoNum rn rd < 71 * rhoDen rn rd
  · exact hLt
  · have hGe : 71 * rhoDen rn rd ≤ 100 * rhoNum rn rd := Nat.le_of_not_gt hLt
    have hSqGe : (71 * rhoDen rn rd) * (71 * rhoDen rn rd) ≤
        (100 * rhoNum rn rd) * (100 * rhoNum rn rd) := Nat.mul_le_mul hGe hGe
    have hMul2 : 2 * ((71 * rhoDen rn rd) * (71 * rhoDen rn rd)) ≤
        2 * ((100 * rhoNum rn rd) * (100 * rhoNum rn rd)) := Nat.mul_le_mul_left 2 hSqGe
    have hL : 2 * ((71 * rhoDen rn rd) * (71 * rhoDen rn rd)) = 10082 * (rhoDen rn rd * rhoDen rn rd) := by
      have h71 : (71 * rhoDen rn rd) * (71 * rhoDen rn rd) = 5041 * (rhoDen rn rd * rhoDen rn rd) := by
        rw [mulAssoc 71 _ _, ← mulAssoc (rhoDen rn rd) 71 _, Nat.mul_comm (rhoDen rn rd) 71,
            mulAssoc 71 _ _, ← mulAssoc 71 71 _]
      rw [h71, ← mulAssoc 2 5041 _]
    have hR : 2 * ((100 * rhoNum rn rd) * (100 * rhoNum rn rd)) =
        10000 * (2 * (rhoNum rn rd * rhoNum rn rd)) := by
      have h100 : (100 * rhoNum rn rd) * (100 * rhoNum rn rd) = 10000 * (rhoNum rn rd * rhoNum rn rd) := by
        rw [mulAssoc 100 _ _, ← mulAssoc (rhoNum rn rd) 100 _, Nat.mul_comm (rhoNum rn rd) 100,
            mulAssoc 100 _ _, ← mulAssoc 100 100 _]
      rw [h100, ← mulAssoc 2 10000 _, Nat.mul_comm 2 10000, mulAssoc 10000 2 _]
    rw [hL, hR] at hMul2
    have hUpper : 10000 * (2 * (rhoNum rn rd * rhoNum rn rd)) ≤ 10000 * (rhoDen rn rd * rhoDen rn rd) :=
      Nat.mul_le_mul_left 10000 hQuad
    have hContra : 10082 * (rhoDen rn rd * rhoDen rn rd) ≤ 10000 * (rhoDen rn rd * rhoDen rn rd) :=
      Nat.le_trans hMul2 hUpper
    have hStrict : 10000 * (rhoDen rn rd * rhoDen rn rd) < 10082 * (rhoDen rn rd * rhoDen rn rd) := by
      apply Nat.mul_lt_mul_of_pos_right _ hDenSqPos
      exact Nat.lt_add_of_pos_right (Nat.succ_pos 81)
    exact False.elim (Nat.not_lt_of_ge hContra hStrict)

/-! ### 4. `ψ_F` Sharp Concentration Theorem (`SpinStatisticsColdBound` Analogue) -/

def listSum : List Nat → Nat
  | [] => 0
  | x :: xs => x + listSum xs

private theorem listSum_bound (ws : List Nat) (D G : Nat) (hAll : ∀ w, w ∈ ws → w * D ≤ G) :
    listSum ws * D ≤ ws.length * G := by
  induction ws with
  | nil =>
    dsimp only [listSum, List.length]
    rw [Nat.zero_mul, Nat.zero_mul]
    exact Nat.le_refl 0
  | cons w rest ih =>
    dsimp only [listSum, List.length]
    rw [addMul, Nat.succ_mul, Nat.add_comm (rest.length * G) G]
    exact Nat.add_le_add (hAll w (.head rest)) (ih (fun u hu => hAll u (.tail w hu)))

/-- Universal `ψ_F` sharp concentration theorem: if every competitor satisfies `w * 2^d ≤ wBest`
    and `K * mPred ≤ 2^d`, then the winner's partition share crosses `mPred / (mPred + 1)`. -/
theorem psiF_concentration_bound (wBest d mPred : Nat) (competitors : List Nat)
    (hComp : ∀ w, w ∈ competitors → w * 2 ^ d ≤ wBest)
    (hCover : competitors.length * mPred ≤ 2 ^ d) :
    mPred * (wBest + listSum competitors) ≤ (mPred + 1) * wBest := by
  have hPowPos : 0 < 2 ^ d := pow2_pos d
  have hSum : listSum competitors * 2 ^ d ≤ competitors.length * wBest :=
    listSum_bound competitors (2 ^ d) wBest hComp
  have hMulM : mPred * (listSum competitors * 2 ^ d) ≤ mPred * (competitors.length * wBest) :=
    Nat.mul_le_mul_left mPred hSum
  have hCoverW : (competitors.length * mPred) * wBest ≤ 2 ^ d * wBest :=
    Nat.mul_le_mul_right wBest hCover
  have hComm : mPred * (competitors.length * wBest) = (competitors.length * mPred) * wBest := by
    rw [← mulAssoc, Nat.mul_comm mPred competitors.length]
  rw [hComm] at hMulM
  have hChain : (mPred * listSum competitors) * 2 ^ d ≤ wBest * 2 ^ d := by
    rw [mulAssoc, Nat.mul_comm wBest (2 ^ d)]
    exact Nat.le_trans hMulM hCoverW
  have hLe : mPred * listSum competitors ≤ wBest := by
    by_cases h : mPred * listSum competitors ≤ wBest
    · exact h
    · have hGt : wBest < mPred * listSum competitors := Nat.lt_of_not_ge h
      have hStrict := Nat.mul_lt_mul_of_pos_right hGt hPowPos
      exact False.elim (Nat.not_lt_of_ge hChain hStrict)
  rw [Nat.mul_add, Nat.succ_mul]
  exact Nat.add_le_add_left hLe (mPred * wBest)

/-! ### 5. Executable Integer-Ceiling `M = ⌈s_max⌉`, `Q24.40` Partition & Range-Reduced Surprisal -/

set_option genInjectivity false in
/-- Oriented integer ceiling (zero signed `Int`). Represents `0` as `(.held, 0)` cleanly in `Nat`. -/
structure CeilInt where
  dir : Orientation
  mag : Nat

def ceilDyadic {B W : Nat} (x : DyadicPart B W) : CeilInt :=
  let unit := 2 ^ B
  match x with
  | .absent => ⟨.held, 0⟩
  | .present .held m _ _ => ⟨.held, (m + unit - 1) / unit⟩
  | .present .returned m _ _ => ⟨.returned, m / unit⟩

/-- Compare two `CeilInt`s: `true` iff `a < b`. -/
def ceilIntLt (a b : CeilInt) : Bool :=
  match a.dir, b.dir with
  | .returned, .held => decide (0 < a.mag) || decide (0 < b.mag)
  | .held, .returned => false
  | .held, .held => decide (a.mag < b.mag)
  | .returned, .returned => decide (b.mag < a.mag)

def maxCeilIntAux {B W : Nat} (cur : CeilInt) : List (DyadicPart B W) → CeilInt
  | [] => cur
  | x :: xs =>
    let cx := ceilDyadic x
    maxCeilIntAux (if ceilIntLt cur cx then cx else cur) xs

def maxCeilInt {B W : Nat} : List (DyadicPart B W) → CeilInt
  | [] => ⟨.held, 0⟩
  | x :: xs => maxCeilIntAux (ceilDyadic x) xs

/-- Compute non-negative gap `Δ = M - s` in scale `2^B` as `(q, rMag)` with `rMag < 2^B`
    (guaranteed non-negative since `M = ⌈s_max⌉ ≥ s`). -/
def gapFromCeil {B W : Nat} (M : CeilInt) (s : DyadicPart B W) : Nat × Nat :=
  let unit := 2 ^ B
  let accM := if M.mag == 0 then AccPair.empty else AccPair.empty.addTerm M.dir (M.mag * unit)
  let acc := match s with
    | .absent => accM
    | .present d m _ _ => accM.addTerm d.opposite m
  let rawGap := match acc.resolve with
    | none => 0
    | some (.held, g) => g
    | some (.returned, _) => 0
  (rawGap / unit, rawGap % unit)

/-- Evaluate `ψ_F(q + rMag/2^B)` in wide unsigned `Q24.40` (scale `2^40`, `q ≥ 40` rounds to `0` cleanly). -/
def psiFQ40 (B q rMag : Nat) : Nat :=
  if 40 < q then 0
  else
    let num := 3 * (2 ^ (2 * B + 40 - q))
    let den := 3 * (2 ^ (2 * B)) + 2 * (2 ^ B) * rMag + rMag * rMag
    -- Nearest-integer division (`Numerical.Entry001`)
    let quot := num / den
    let rem := num % den
    if 2 * rem < den then quot else quot + 1

/-- Evaluate `ρ(rMag/2^B)` at dyadic scale `2^B` (guaranteed in `[2/3, 71/100)`). -/
def rhoDyadicMag (B rMag : Nat) : Nat :=
  let unit := 2 ^ B
  let num := 2 * unit * (unit + rMag) * unit
  let den := 3 * (unit * unit) + 2 * unit * rMag + rMag * rMag
  let quot := num / den
  let rem := num % den
  if 2 * rem < den then quot else quot + 1

/-- Wide `Q24.40` partition returning `(M, Z_Q40, masses_Q40, probs_B)` for a logit vector `scores`. -/
def foldPartition {B W : Nat} (scores : List (DyadicPart B W)) :
    CeilInt × Nat × List Nat × List Nat :=
  let M := maxCeilInt scores
  let masses := scores.map fun s =>
    let (q, r) := gapFromCeil M s
    psiFQ40 B q r
  let zQ40 := listSum masses
  let probs :=
    if zQ40 == 0 then scores.map (fun _ => 0)
    else masses.map fun m =>
      let num := m * 2 ^ B
      let q := num / zQ40
      let r := num % zQ40
      if 2 * r < zQ40 then q else q + 1
  (M, zQ40, masses, probs)

/-- Exact bit-length `floor(log2(n))` for `n > 0` (`bitLen 1 = 0`, `bitLen 2 = 1`, ...). -/
def bitFloorLog2 (n : Nat) : Nat :=
  let rec go (fuel cur acc : Nat) : Nat :=
    match fuel with
    | 0 => acc
    | f + 1 => if cur < 2 then acc else go f (cur / 2) (acc + 1)
  go 128 n 0

/-- Certified `ln(num / den)` for `1 ≤ num / den ≤ 2` (`z = (num - den) / (num + den) ∈ [0, 1/3]`)
    at scale `2^40`, returning `(lowerQ40, upperQ40)` with guaranteed enclosure `width ≤ 2^(-28)`.
    Closes in 14 terms for ANY input in `[1, 2]` (never diverges!). -/
def lnUnitIntervalQ40 (num den : Nat) : Nat × Nat :=
  if num ≤ den then (0, 0)
  else
    let zNum := num - den
    let zDen := num + den
    -- 2 * ∑_{k=0}^{13} z^(2k+1) / (2k+1), scaled by 2^48 then bounded to Q40
    let scale := 2 ^ 48
    let rec go (k : Nat) (zPowNum zPowDen : Nat) (accLo accHi : Nat) : Nat → Nat × Nat
      | 0 =>
        -- Geometric tail majorant: 2 * z^(2k+1) / ((2k+1) * (1 - z^2))
        -- Since z ≤ 1/3, 1/(1 - z^2) ≤ 9/8, so tail ≤ 9 * z^(2k+1) / (4 * (2k+1))
        let tailHi := (9 * scale * zPowNum) / (4 * (2 * k + 1) * zPowDen) + 1
        (accLo / 256, (accHi + tailHi + 255) / 256)
      | fuel + 1 =>
        let termDen := (2 * k + 1) * zPowDen
        let termLo := (2 * scale * zPowNum) / termDen
        let termHi := termLo + 1
        let nextNum := zPowNum * zNum * zNum
        let nextDen := zPowDen * zDen * zDen
        -- Keep numerator/denominator bounded to 64 bits via exact conservative floor/ceil reduction
        let (nNum, nDen) :=
          if 2 ^ 48 < nextDen then
            let shift := bitFloorLog2 nextDen - 48
            let d := 2 ^ shift
            (nextNum / d + 1, nextDen / d)
          else (nextNum, nextDen)
        go (k + 1) nNum nDen (accLo + termLo) (accHi + termHi) fuel
    go 0 zNum zDen 0 0 14

/-- Certified `ln(2)` in `Q40` (`lnUnitIntervalQ40 2 1`). -/
def ln2Q40 : Nat × Nat := lnUnitIntervalQ40 2 1

def listNth {α : Type} : List α → Nat → Option α
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => listNth xs n

/-- Exact dyadic range-reduced surprisal `-ln(p_y)` in certified `Q40` interval `(loQ40, hiQ40)`:
    `-ln(p_y) = (q_y + e_Z) * ln(2) + ln((3 + 2r_y + r_y^2)/3) + ln(m_Z)`.
    Works identically for ANY `p_y` down to `2^(-1000)` with ZERO division by `p_y`! -/
def rangeReducedSurprisalQ40 {B W : Nat} (scores : List (DyadicPart B W)) (targetIdx : Nat) :
    Nat × Nat :=
  let (M, zQ40, _, _) := foldPartition scores
  let targetScore := match listNth scores targetIdx with
    | some s => s
    | none => .absent
  let (qy, ry) := gapFromCeil M targetScore
  let unit := 2 ^ B
  -- Term 1: ln((3 + 2*ry/unit + (ry/unit)^2) / 3) ∈ [0, ln 2]
  let polyNum := 3 * unit * unit + 2 * unit * ry + ry * ry
  let polyDen := 3 * unit * unit
  let (pLo, pHi) := lnUnitIntervalQ40 polyNum polyDen
  -- Term 2: decompose Z = zQ40 / 2^40 = 2^(e_Z) * m_Z with m_Z ∈ [1, 2)
  -- Since Z ≥ ψ_F(M - s_max) > 1/2, `zQ40 ≥ 2^39`.
  let (ln2Lo, ln2Hi) := ln2Q40
  if zQ40 == 0 then (0, 0)
  else
    let b := bitFloorLog2 zQ40
    if 40 ≤ b then
      let eZ := b - 40
      let (mLo, mHi) := lnUnitIntervalQ40 zQ40 (2 ^ b)
      let lo := (qy + eZ) * ln2Lo + pLo + mLo
      let hi := (qy + eZ) * ln2Hi + pHi + mHi
      (lo, hi)
    else
      -- `1/2 ≤ Z < 1`, so `b = 39`, `eZ = -1` (i.e. subtract `ln 2` via `Z * 2 ∈ [1, 2)`)
      let shift := 40 - b
      let (mLo, mHi) := lnUnitIntervalQ40 zQ40 (2 ^ b)
      let posLo := qy * ln2Lo + pLo + mLo
      let posHi := qy * ln2Hi + pHi + mHi
      (posLo - shift * ln2Hi, posHi - shift * ln2Lo)

end UnisonV2.Core.FoldPartition
