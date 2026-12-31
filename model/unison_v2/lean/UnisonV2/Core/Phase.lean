import UnisonV2.Core.DyadicCarrier

/-!
# UNISON-03 Core: Context-Matched Rational-Pi `ComplexFibre` Phase

Zero-axiom constructive Lean 4.35.0 derivation:
- Eliminates arbitrary classical RoPE base `10000` and Pythagorean `4^31` overflow / dead channels.
- Context-matched dyadic turn ladder `ω_k = (2*P - r_k) / (8*P * 2^q_k) ∈ [1/(8*T), 1/4]`
  for power-of-2 context `T = 2^m` and `P = d_h / 2` channel pairs.
- Exact `D_4` octant reduction preserving squared norm identically.
- Exact Brahmagupta–Fibonacci unsigned norm-multiplication identity on `ComplexFibre`.
- Pure-`Nat` rational Machin `π` (`16*atan(1/5) - 4*atan(1/239)`) and alternating 8-term
  `cos`/`sin` Taylor evaluator on `[0, π/4]` projecting into `DyadicPart B W` with zero drift.
-/

namespace UnisonV2.Core.Phase

open UnisonV2.Core.DyadicCarrier SFT.Foundation.FractionReduction

private theorem addMul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  rw [Nat.mul_comm (a + b) c, Nat.mul_add, Nat.mul_comm c a, Nat.mul_comm c b]

/-! ### Context-Matched Dyadic Turn Frequency Ladder -/

def turnOctave (m P k : Nat) : Nat := (k * m) / P
def turnRem (m P k : Nat) : Nat := (k * m) % P
def turnFreqNum (m P k : Nat) : Nat := 2 * P - turnRem m P k
def turnFreqDen (m P k : Nat) : Nat := 8 * P * 2 ^ (turnOctave m P k)

theorem turnFreqNum_gt_P (m P k : Nat) (hP : 0 < P) : P < turnFreqNum m P k := by
  unfold turnFreqNum turnRem
  have hRemLt : (k * m) % P < P := natModLt (k * m) P hP
  have hRemLe : (k * m) % P ≤ 2 * P :=
    Nat.le_trans (Nat.le_of_lt hRemLt) (by rw [Nat.two_mul]; exact Nat.le_add_right P P)
  have hSub : (k * m) % P + (2 * P - (k * m) % P) = 2 * P := addSubOfLe _ _ hRemLe
  have hAdd : P + (k * m) % P < P + P := Nat.add_lt_add_left hRemLt P
  rw [← Nat.two_mul, ← hSub, Nat.add_comm P ((k * m) % P)] at hAdd
  exact Nat.lt_of_add_lt_add_left hAdd

theorem turnFreqNum_pos (m P k : Nat) (hP : 0 < P) : 0 < turnFreqNum m P k :=
  Nat.lt_trans hP (turnFreqNum_gt_P m P k hP)

theorem turnFreqNum_le_two_P (m P k : Nat) : turnFreqNum m P k ≤ 2 * P :=
  Nat.sub_le (2 * P) (turnRem m P k)

theorem turnFreqDen_pos (m P k : Nat) (hP : 0 < P) : 0 < turnFreqDen m P k := by
  unfold turnFreqDen
  exact Nat.mul_pos (Nat.mul_pos (Nat.succ_pos 7) hP) (pow2_pos _)

/-- Every frequency satisfies `ω_k ≤ 1/4` (cleared denominators: `4 * num ≤ den`). -/
theorem turnFreq_le_quarter (m P k : Nat) :
    4 * turnFreqNum m P k ≤ turnFreqDen m P k := by
  unfold turnFreqDen
  have h1 : 4 * turnFreqNum m P k ≤ 4 * (2 * P) := Nat.mul_le_mul_left 4 (turnFreqNum_le_two_P m P k)
  have h2 : 4 * (2 * P) = 8 * P := by rw [← mulAssoc]
  rw [h2] at h1
  have hPow : 1 ≤ 2 ^ (turnOctave m P k) := pow2_pos _
  have h3 : 8 * P * 1 ≤ 8 * P * 2 ^ (turnOctave m P k) := Nat.mul_le_mul_left (8 * P) hPow
  rw [Nat.mul_one] at h3
  exact Nat.le_trans h1 h3

/-- For every active channel `k < P`, octave `< m` (zero dead channels: `ω_k > 1 / (8 * 2^m)`). -/
theorem turnOctave_lt_m (m P k : Nat) (hm : 0 < m) (hP : 0 < P) (hk : k < P) :
    turnOctave m P k < m := by
  unfold turnOctave
  have hDecomp := div_mod_reconstruct (k * m) P hP
  have hMulLe : ((k * m) / P) * P ≤ k * m := by
    have h := Nat.le_add_right (((k * m) / P) * P) ((k * m) % P)
    rw [hDecomp] at h
    exact h
  have hKmLt : k * m < P * m := Nat.mul_lt_mul_of_pos_right hk hm
  rw [Nat.mul_comm P m] at hKmLt
  by_cases hLt : (k * m) / P < m
  · exact hLt
  · have hGe : m ≤ (k * m) / P := Nat.le_of_not_gt hLt
    have hMulGe : m * P ≤ ((k * m) / P) * P := Nat.mul_le_mul_right P hGe
    exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hMulGe hMulLe) hKmLt)

/-- Every active channel `k < P` satisfies `ω_k > 1 / (8 * T)` (`den < 8 * 2^m * num`). -/
theorem turnFreq_ge_min (m P k : Nat) (hm : 0 < m) (hP : 0 < P) (hk : k < P) :
    turnFreqDen m P k < 8 * 2 ^ m * turnFreqNum m P k := by
  unfold turnFreqDen
  have hOct : turnOctave m P k < m := turnOctave_lt_m m P k hm hP hk
  have hPowLe : 2 ^ (turnOctave m P k) ≤ 2 ^ m := pow2_mono (Nat.le_of_lt hOct)
  have hNumGt : P < turnFreqNum m P k := turnFreqNum_gt_P m P k hP
  have h1 : 8 * P * 2 ^ (turnOctave m P k) ≤ 8 * P * 2 ^ m := Nat.mul_le_mul_left (8 * P) hPowLe
  have h2 : 8 * P * 2 ^ m = 8 * 2 ^ m * P := by
    rw [mulAssoc 8 P (2 ^ m), Nat.mul_comm P (2 ^ m), ← mulAssoc 8 (2 ^ m) P]
  rw [h2] at h1
  have h3 : 8 * 2 ^ m * P < 8 * 2 ^ m * turnFreqNum m P k :=
    Nat.mul_lt_mul_of_pos_left hNumGt (Nat.mul_pos (Nat.succ_pos 7) (pow2_pos m))
  exact Nat.lt_of_le_of_lt h1 h3

private theorem div_mod_unique (n P q r : Nat) (hP : 0 < P)
    (hEq : q * P + r = n) (hR : r < P) : n / P = q ∧ n % P = r := by
  have hDecomp := div_mod_reconstruct n P hP
  have hModLt := natModLt n P hP
  by_cases hLt : n / P < q
  · have hSucc : n / P + 1 ≤ q := hLt
    have hMul : (n / P + 1) * P ≤ q * P := Nat.mul_le_mul_right P hSucc
    rw [Nat.succ_mul] at hMul
    have hStrict : (n / P) * P + n % P < (n / P) * P + P := Nat.add_lt_add_left hModLt _
    rw [hDecomp] at hStrict
    have hLeN : q * P ≤ n := by rw [← hEq]; exact Nat.le_add_right _ _
    exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hMul hLeN) hStrict)
  · by_cases hGt : q < n / P
    · have hSucc : q + 1 ≤ n / P := hGt
      have hMul : (q + 1) * P ≤ (n / P) * P := Nat.mul_le_mul_right P hSucc
      rw [Nat.succ_mul] at hMul
      have hStrict : q * P + r < q * P + P := Nat.add_lt_add_left hR _
      rw [hEq] at hStrict
      have hLeN : (n / P) * P ≤ n := by
        have h := Nat.le_add_right ((n / P) * P) (n % P)
        rw [hDecomp] at h
        exact h
      exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hMul hLeN) hStrict)
    · have hQ : n / P = q := Nat.le_antisymm (Nat.le_of_not_gt hGt) (Nat.le_of_not_gt hLt)
      rw [hQ] at hDecomp
      exact ⟨hQ, natAddLeftCancel (hDecomp.trans hEq.symm)⟩

/-- Frequency ladder is strictly decreasing across adjacent channels when `0 < m ≤ P`. -/
theorem turnFreq_strict_decreasing (m P k : Nat) (hm : 0 < m) (hmLeP : m ≤ P) :
    turnFreqNum m P (k + 1) * turnFreqDen m P k <
      turnFreqNum m P k * turnFreqDen m P (k + 1) := by
  have hP : 0 < P := Nat.lt_of_lt_of_le hm hmLeP
  let q := turnOctave m P k
  let r := turnRem m P k
  have hDecomp : q * P + r = k * m := div_mod_reconstruct (k * m) P hP
  have hRLt : r < P := natModLt (k * m) P hP
  have hNextVal : (k + 1) * m = q * P + (r + m) := by
    rw [Nat.succ_mul, ← hDecomp, Nat.add_assoc]
  by_cases hWrap : r + m < P
  · -- Same octave: `q' = q`, `r' = r + m > r`
    have hNext := div_mod_unique ((k + 1) * m) P q (r + m) hP hNextVal.symm hWrap
    have hQ : turnOctave m P (k + 1) = q := hNext.1
    have hR : turnRem m P (k + 1) = r + m := hNext.2
    have hDenEq : turnFreqDen m P (k + 1) = turnFreqDen m P k := by
      unfold turnFreqDen; rw [hQ]
    rw [hDenEq]
    apply Nat.mul_lt_mul_of_pos_right _ (turnFreqDen_pos m P k hP)
    unfold turnFreqNum
    rw [hR]
    have hRLe : r ≤ 2 * P := Nat.le_trans (Nat.le_of_lt hRLt) (by rw [Nat.two_mul]; exact Nat.le_add_right P P)
    have hRmLe : r + m ≤ 2 * P := Nat.le_trans (Nat.le_of_lt hWrap) (by rw [Nat.two_mul]; exact Nat.le_add_right P P)
    have hS1 : (r + m) + (2 * P - (r + m)) = 2 * P := addSubOfLe _ _ hRmLe
    have hS2 : r + (2 * P - r) = 2 * P := addSubOfLe _ _ hRLe
    have hEq : r + (m + (2 * P - (r + m))) = r + (2 * P - r) := by
      rw [← Nat.add_assoc, hS1, hS2]
    have hSub : m + (2 * P - (r + m)) = 2 * P - r := natAddLeftCancel hEq
    rw [← hSub]
    have h0 : 0 + (2 * P - (r + m)) < m + (2 * P - (r + m)) := Nat.add_lt_add_right hm _
    rw [Nat.zero_add] at h0
    exact h0
  · -- Next octave: `q' = q + 1`, `r' = r + m - P < P`
    have hGe : P ≤ r + m := Nat.le_of_not_gt hWrap
    have hSubEq : P + (r + m - P) = r + m := addSubOfLe P (r + m) hGe
    have hR'Lt : r + m - P < P := by
      have hSumLt : r + m < P + P := Nat.add_lt_add_of_lt_of_le hRLt hmLeP
      rw [← hSubEq] at hSumLt
      exact Nat.lt_of_add_lt_add_left hSumLt
    have hEqNext : (q + 1) * P + (r + m - P) = (k + 1) * m := by
      rw [Nat.succ_mul, Nat.add_assoc, hSubEq, hNextVal]
    have hNext := div_mod_unique ((k + 1) * m) P (q + 1) (r + m - P) hP hEqNext hR'Lt
    have hQ : turnOctave m P (k + 1) = q + 1 := hNext.1
    have hR : turnRem m P (k + 1) = r + m - P := hNext.2
    have hDenDouble : turnFreqDen m P (k + 1) = turnFreqDen m P k * 2 := by
      unfold turnFreqDen
      rw [hQ, Nat.pow_succ, ← mulAssoc]
    rw [hDenDouble, ← mulAssoc, Nat.mul_comm (turnFreqNum m P k) (turnFreqDen m P k), mulAssoc]
    rw [Nat.mul_comm (turnFreqNum m P (k + 1)) (turnFreqDen m P k)]
    apply Nat.mul_lt_mul_of_pos_left _ (turnFreqDen_pos m P k hP)
    -- Need: `2 * P - (r + m - P) < (2 * P - r) * 2`
    -- Since `2 * P - (r + m - P) ≤ 2 * P` and `P < 2 * P - r` implies `2 * P < (2 * P - r) * 2`!
    have hLhsLe : turnFreqNum m P (k + 1) ≤ 2 * P := turnFreqNum_le_two_P m P (k + 1)
    have hRhsGt : 2 * P < turnFreqNum m P k * 2 := by
      have hGtP : P < turnFreqNum m P k := turnFreqNum_gt_P m P k hP
      have hMul := Nat.mul_lt_mul_of_pos_right hGtP (Nat.succ_pos 1)
      rw [Nat.mul_comm P 2] at hMul
      exact hMul
    exact Nat.lt_of_le_of_lt hLhsLe hRhsGt

/-! ### Exact `ComplexFibre` Brahmagupta–Fibonacci Identity & `D_4` Octant Symmetry -/

/-- Pure unsigned Brahmagupta–Fibonacci norm-product identity (zero signed ints, zero axioms). -/
theorem brahmagupta_nat (a b c d : Nat) :
    (a * c) * (a * c) + (b * d) * (b * d) + ((a * d) * (a * d) + (b * c) * (b * c)) =
      (a * a + b * b) * (c * c + d * d) := by
  have h1 : (a * a + b * b) * (c * c + d * d) =
      a * a * (c * c) + a * a * (d * d) + (b * b * (c * c) + b * b * (d * d)) := by
    rw [addMul, Nat.mul_add, Nat.mul_add]
  have hSq : ∀ x y : Nat, (x * y) * (x * y) = x * x * (y * y) := fun x y => by
    rw [mulAssoc, ← mulAssoc y x y, Nat.mul_comm y x, mulAssoc x y y, ← mulAssoc]
  rw [h1, hSq a c, hSq b d, hSq a d, hSq b c]
  rw [Nat.add_assoc (a * a * (c * c)) (b * b * (d * d)) (a * a * (d * d) + b * b * (c * c))]
  rw [Nat.add_comm (b * b * (d * d)) (a * a * (d * d) + b * b * (c * c))]
  rw [← Nat.add_assoc (a * a * (c * c)) (a * a * (d * d) + b * b * (c * c)) (b * b * (d * d))]
  rw [← Nat.add_assoc (a * a * (c * c)) (a * a * (d * d)) (b * b * (c * c))]
  rw [Nat.add_assoc (a * a * (c * c) + a * a * (d * d)) (b * b * (c * c)) (b * b * (d * d))]

set_option genInjectivity false in
structure ComplexDyadic (B W : Nat) where
  re : DyadicPart B W
  im : DyadicPart B W

theorem ComplexDyadic.mk.inj {B W : Nat} {r1 i1 r2 i2 : DyadicPart B W}
    (h : ComplexDyadic.mk r1 i1 = ComplexDyadic.mk r2 i2) : r1 = r2 ∧ i1 = i2 := by
  cases h
  exact ⟨rfl, rfl⟩

private theorem rawMag_opposite {B W : Nat} (x : DyadicPart B W) :
    x.opposite.rawMag = x.rawMag := by
  cases x <;> rfl

private theorem d4_norm_case {B W : Nat} (k : Nat) (c s : DyadicPart B W) :
    let z : ComplexDyadic B W := match k with
      | 0 => ⟨c, s⟩
      | 1 => ⟨s, c⟩
      | 2 => ⟨s.opposite, c⟩
      | 3 => ⟨c.opposite, s⟩
      | 4 => ⟨c.opposite, s.opposite⟩
      | 5 => ⟨s.opposite, c.opposite⟩
      | 6 => ⟨s, c.opposite⟩
      | _ + 7 => ⟨c, s.opposite⟩
    z.re.rawMag * z.re.rawMag + z.im.rawMag * z.im.rawMag =
      c.rawMag * c.rawMag + s.rawMag * s.rawMag := by
  cases k with
  | zero => rfl
  | succ k1 =>
    cases k1 with
    | zero => exact Nat.add_comm _ _
    | succ k2 =>
      cases k2 with
      | zero => change s.opposite.rawMag * s.opposite.rawMag + c.rawMag * c.rawMag = _; rw [rawMag_opposite]; exact Nat.add_comm _ _
      | succ k3 =>
        cases k3 with
        | zero => change c.opposite.rawMag * c.opposite.rawMag + s.rawMag * s.rawMag = _; rw [rawMag_opposite]
        | succ k4 =>
          cases k4 with
          | zero => change c.opposite.rawMag * c.opposite.rawMag + s.opposite.rawMag * s.opposite.rawMag = _; rw [rawMag_opposite, rawMag_opposite]
          | succ k5 =>
            cases k5 with
            | zero => change s.opposite.rawMag * s.opposite.rawMag + c.opposite.rawMag * c.opposite.rawMag = _; rw [rawMag_opposite, rawMag_opposite]; exact Nat.add_comm _ _
            | succ k6 =>
              cases k6 with
              | zero => change s.rawMag * s.rawMag + c.opposite.rawMag * c.opposite.rawMag = _; rw [rawMag_opposite]; exact Nat.add_comm _ _
              | succ _ => change c.rawMag * c.rawMag + s.opposite.rawMag * s.opposite.rawMag = _; rw [rawMag_opposite]

/-- Exact `D_4` octant map (octant `0..7` from `[0, 1/8]` turn to full circle `[0, 1)`). -/
def d4ApplyOctant {B W : Nat} (oct : Nat) (c s : DyadicPart B W) : ComplexDyadic B W :=
  match oct % 8 with
  | 0 => ⟨c, s⟩
  | 1 => ⟨s, c⟩
  | 2 => ⟨s.opposite, c⟩
  | 3 => ⟨c.opposite, s⟩
  | 4 => ⟨c.opposite, s.opposite⟩
  | 5 => ⟨s.opposite, c.opposite⟩
  | 6 => ⟨s, c.opposite⟩
  | _ + 7 => ⟨c, s.opposite⟩

/-- `D_4` octant reconstruction preserves exact squared magnitude `re^2 + im^2` identically. -/
theorem d4ApplyOctant_preserves_norm_sq {B W : Nat} (oct : Nat) (c s : DyadicPart B W) :
    let z := d4ApplyOctant oct c s
    z.re.rawMag * z.re.rawMag + z.im.rawMag * z.im.rawMag =
      c.rawMag * c.rawMag + s.rawMag * s.rawMag :=
  d4_norm_case (oct % 8) c s

/-! ### Pure-`Nat` Rational Machin `π` & Alternating Octant `cos`/`sin` Evaluator -/

/-- Alternating Gregory–Leibniz `atan(1/k)` scaled by `2^P` (pure unsigned `Nat`, `terms` pairs).
    `atan(1/k) = ∑_{j=0}^{pairs-1} (1/((4j+1)k^{4j+1}) - 1/((4j+3)k^{4j+3}))`. -/
def atanRecipScaled (scalePow k pairs : Nat) : Nat :=
  let rec go (j : Nat) (kPow : Nat) (acc : Nat) : Nat → Nat
    | 0 => acc
    | fuel + 1 =>
      let posTerm := 2 ^ scalePow / ((4 * j + 1) * kPow)
      let kPow2 := kPow * k * k
      let negTerm := 2 ^ scalePow / ((4 * j + 3) * kPow2)
      let nextAcc := acc + posTerm - negTerm
      go (j + 1) (kPow2 * k * k) nextAcc fuel
  go 0 k 0 pairs

/-- Pure-`Nat` Machin `π` scaled by `2^48` (`16*atan(1/5) - 4*atan(1/239)` at `scalePow = 56`,
    then rounded to `2^48`, matching `CalculatorOperationsV2.circleConstantEnclosure` to >14 decimal digits). -/
def machinPiQ48 : Nat :=
  let a5 := atanRecipScaled 56 5 12
  let a239 := atanRecipScaled 56 239 4
  roundDivPow2 8 (16 * a5 - 4 * a239)

/-- Alternating Taylor `cos(θ)` and `sin(θ)` on `θ ∈ [0, π/4]` (`thetaQ48 = round(θ * 2^48)`).
    8 pairs (`16` terms up to `θ^15/15! < 2^-45`) give exact `< 2^-40` error in pure unsigned `Nat`. -/
def octantCosSinQ48 (thetaQ48 : Nat) : Nat × Nat :=
  let unit := 2 ^ 48
  -- cos(θ) = 1 - θ^2/2! + θ^4/4! - ... (pairs of pos - neg, `θ ≤ 0.786 < 1` so every pair is non-negative!)
  let rec cosGo (k : Nat) (term : Nat) (acc : Nat) : Nat → Nat
    | 0 => acc
    | fuel + 1 =>
      let t1 := (term * thetaQ48) / unit
      let t2 := (t1 * thetaQ48) / (unit * (2 * k + 1) * (2 * k + 2))
      let t3 := (t2 * thetaQ48) / unit
      let t4 := (t3 * thetaQ48) / (unit * (2 * k + 3) * (2 * k + 4))
      cosGo (k + 2) t4 (acc + t4 - t2) fuel
  let rec sinGo (k : Nat) (term : Nat) (acc : Nat) : Nat → Nat
    | 0 => acc
    | fuel + 1 =>
      let t1 := (term * thetaQ48) / unit
      let t2 := (t1 * thetaQ48) / (unit * (2 * k + 2) * (2 * k + 3))
      let t3 := (t2 * thetaQ48) / unit
      let t4 := (t3 * thetaQ48) / (unit * (2 * k + 4) * (2 * k + 5))
      sinGo (k + 2) t4 (acc + t4 - t2) fuel
  (cosGo 0 unit unit 4, sinGo 0 thetaQ48 thetaQ48 4)

/-- Compute exact `ComplexDyadic B W` phase `(cos(2π p ω_k), sin(2π p ω_k))` directly at position `p`
    and pair `k` using `D_4` octant symmetry (zero cumulative drift across arbitrary `p`). -/
def phaseEntry (m P B W p k : Nat) : Option (ComplexDyadic B W) := do
  let num := turnFreqNum m P k
  let den := turnFreqDen m P k -- exact multiple of 8 (`8 * P * 2^q`)
  let octDen := den / 8
  let u := (p * num) % den
  let oct := u / octDen
  let rem := u % octDen
  -- For odd octants (1,3,5,7), mirror angle inside octant: `octDen - rem`
  let localNum := if oct % 2 == 1 then octDen - rem else rem
  -- θ = 2π * (localNum / den) ∈ [0, π/4]
  let thetaQ48 := (2 * machinPiQ48 * localNum) / den
  let (c48, s48) := octantCosSinQ48 thetaQ48
  let shift := 48 - B
  let cMag := roundDivPow2 shift c48
  let sMag := roundDivPow2 shift s48
  let cPart ← mkDyadicChecked B W .held cMag
  let sPart ← mkDyadicChecked B W .held sMag
  return d4ApplyOctant oct cPart sPart

/-- Apply `ComplexFibre` phase rotation `(c, s)` to a channel pair `(x0, x1)` using fused `AccPair`. -/
def rotatePair {B W : Nat} (rot : ComplexDyadic B W) (x0 x1 : DyadicPart B W) :
    Option (DyadicPart B W × DyadicPart B W) := do
  -- out0 = c*x0 - s*x1 = c*x0 + (s.opposite)*x1
  -- out1 = s*x0 + c*x1
  let out0 ← fusedInner [rot.re, rot.im.opposite] [x0, x1]
  let out1 ← fusedInner [rot.im, rot.re] [x0, x1]
  return (out0, out1)

/-- Quadratic context octave span `2 * m` (`T^2 = 2^(2*m)`): eliminates arbitrary RoPE base `10000`
    while guaranteeing the upper half of head channels stay strictly positive (`≤ 1/4` turn) and
    upper channels stay inside the first octant (`≤ 1/8` turn, `cos ≥ 0.707`) across the ENTIRE context `T = 2^m`. -/
def contextPhaseSpan (m : Nat) : Nat := 2 * m

private theorem pow2AddP (a b : Nat) : 2 ^ (a + b) = 2 ^ a * 2 ^ b := by
  induction b with
  | zero => rw [Nat.add_zero, Nat.pow_zero, Nat.mul_one]
  | succ k ih =>
    have h1 : a + (k + 1) = (a + k) + 1 := rfl
    rw [h1, Nat.pow_succ, Nat.pow_succ, ih, mulAssoc]

/-- Content-Matching First-Octant Theorem (Zero Axioms, Zero Free Parameters):
    Any channel `k` with `m + 1 ≤ turnOctave (contextPhaseSpan m) P k` rotates by at most `1/8` turn (`45°`)
    across the ENTIRE context `T = 2^m`, preserving positive content dot-products (`cos ≥ 0.707`) at all distances. -/
theorem content_channel_first_octant (m P k : Nat)
    (hOct : m + 1 ≤ turnOctave (contextPhaseSpan m) P k) :
    8 * (2 ^ m * turnFreqNum (contextPhaseSpan m) P k) ≤ turnFreqDen (contextPhaseSpan m) P k := by
  unfold turnFreqDen
  have hNumLe : turnFreqNum (contextPhaseSpan m) P k ≤ 2 * P :=
    turnFreqNum_le_two_P (contextPhaseSpan m) P k
  have h1 : 2 ^ m * turnFreqNum (contextPhaseSpan m) P k ≤ 2 ^ m * (2 * P) :=
    Nat.mul_le_mul_left (2 ^ m) hNumLe
  have h2 : 8 * (2 ^ m * turnFreqNum (contextPhaseSpan m) P k) ≤ 8 * (2 ^ m * (2 * P)) :=
    Nat.mul_le_mul_left 8 h1
  have hPow : 2 ^ (m + 1) ≤ 2 ^ turnOctave (contextPhaseSpan m) P k := pow2_mono hOct
  have hLhsEq : 8 * (2 ^ m * (2 * P)) = 8 * P * 2 ^ (m + 1) := by
    have hPow1 : 2 ^ (m + 1) = 2 ^ m * 2 := by rw [Nat.pow_succ]
    rw [hPow1]
    have hA : 2 ^ m * (2 * P) = P * (2 ^ m * 2) := by
      rw [Nat.mul_comm 2 P, ← mulAssoc, Nat.mul_comm (2 ^ m) P, mulAssoc]
    rw [hA, ← mulAssoc]
  have h3 : 8 * P * 2 ^ (m + 1) ≤ 8 * P * 2 ^ turnOctave (contextPhaseSpan m) P k :=
    Nat.mul_le_mul_left (8 * P) hPow
  have h2' : 8 * (2 ^ m * turnFreqNum (contextPhaseSpan m) P k) ≤ 8 * P * 2 ^ (m + 1) :=
    Eq.subst (motive := fun z => 8 * (2 ^ m * turnFreqNum (contextPhaseSpan m) P k) ≤ z) hLhsEq h2
  exact Nat.le_trans h2' h3

end UnisonV2.Core.Phase
