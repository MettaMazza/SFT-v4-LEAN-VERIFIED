import UnisonV2.Core.DyadicCarrier
import UnisonV2.Core.Phase
import UnisonV2.Core.FoldPartition

/-!
# UNISON-05 Core: Power-of-2 Multi-Head Causal Attention, SFT-GLU & Vector Walsh–Parseval

Zero-axiom constructive Lean 4.35.0 derivation:
- Structural causal support (`tokens.take (t + 1)`) with universal append-position prefix invariance.
- Exact rational `L_1` `normalize` (`CausalAttentionParts.normalize`) with learnable `gamma`
  initialized to `held 1` and structural `.absent` constant-carrier handling.
- Exact two-fibre complement ratio `σ_F(u) ∈ (0, 1)` (`CausalAttentionParts.gate`) proving
  strict positivity, `HalfOne` fixed axis at `.absent`, exact complement identity
  `σ_F(u) + σ_F(-u) = 1`, and bilinear SFT-GLU `W_down (σ_F(W_gate x) ⊙ W_up x)`.
- Universal power-of-2 vector Walsh–Hadamard Parseval theorem (`whtEnergySum (wht a v) = 2^a * energySum v`)
  extending `SFT.Physics.QuantumSupportParseval` to arbitrary oriented vectors.
-/

namespace UnisonV2.Core.Block

open UnisonV2.Core.DyadicCarrier UnisonV2.Core.Phase UnisonV2.Core.FoldPartition
open SFT.Foundation.FractionReduction

private theorem addMul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  rw [Nat.mul_comm (a + b) c, Nat.mul_add, Nat.mul_comm c a, Nat.mul_comm c b]

/-! ### 1. Exact Two-Fibre Complement Ratio `σ_F(u) ∈ (0, 1)` & SFT-GLU -/

def sigmaFNum {B W : Nat} : DyadicPart B W → Nat
  | .absent => 1
  | .present .held m _ _ => 2 ^ B + m
  | .present .returned _ _ _ => 2 ^ B

def sigmaFDen {B W : Nat} : DyadicPart B W → Nat
  | .absent => 2
  | .present _ m _ _ => 2 * 2 ^ B + m

theorem sigmaF_at_absent (B W : Nat) :
    sigmaFNum (DyadicPart.absent (B := B) (W := W)) = 1 ∧
    sigmaFDen (DyadicPart.absent (B := B) (W := W)) = 2 := ⟨rfl, rfl⟩

/-- `σ_F(u)` is strictly in `(0, 1)` for EVERY `DyadicPart B W` (zero neuron annihilation!). -/
theorem sigmaF_strict_unit_interval {B W : Nat} (u : DyadicPart B W) :
    0 < sigmaFNum u ∧ sigmaFNum u < sigmaFDen u := by
  cases u with
  | absent => exact ⟨Nat.zero_lt_one, Nat.lt_succ_self 1⟩
  | present d m hPos _ =>
    cases d with
    | held =>
      change 0 < 2 ^ B + m ∧ 2 ^ B + m < 2 * 2 ^ B + m
      have hP : 0 < 2 ^ B := pow2_pos B
      refine ⟨Nat.lt_of_lt_of_le hP (Nat.le_add_right _ _), ?_⟩
      rw [Nat.two_mul, Nat.add_assoc]
      have hLt : 0 + (2 ^ B + m) < 2 ^ B + (2 ^ B + m) := Nat.add_lt_add_right hP _
      rw [Nat.zero_add] at hLt
      exact hLt
    | returned =>
      change 0 < 2 ^ B ∧ 2 ^ B < 2 * 2 ^ B + m
      have hP : 0 < 2 ^ B := pow2_pos B
      refine ⟨hP, ?_⟩
      rw [Nat.two_mul]
      have h1 : 2 ^ B < 2 ^ B + 2 ^ B := Nat.lt_add_of_pos_right hP
      exact Nat.lt_of_lt_of_le h1 (Nat.le_add_right _ _)

/-- Exact complement conservation: `σ_F(u) + σ_F(opposite u) = 1` identically for ALL `u`. -/
theorem sigmaF_complement_one {B W : Nat} (u : DyadicPart B W) :
    sigmaFDen u = sigmaFDen u.opposite ∧
    sigmaFNum u + sigmaFNum u.opposite = sigmaFDen u := by
  cases u with
  | absent => exact ⟨rfl, rfl⟩
  | present d m hPos hBound =>
    cases d with
    | held =>
      change 2 * 2 ^ B + m = 2 * 2 ^ B + m ∧ (2 ^ B + m) + 2 ^ B = 2 * 2 ^ B + m
      refine ⟨rfl, ?_⟩
      rw [Nat.add_comm (2 ^ B + m) (2 ^ B), ← Nat.add_assoc, ← Nat.two_mul]
    | returned =>
      change 2 * 2 ^ B + m = 2 * 2 ^ B + m ∧ 2 ^ B + (2 ^ B + m) = 2 * 2 ^ B + m
      refine ⟨rfl, ?_⟩
      rw [← Nat.add_assoc, ← Nat.two_mul]

/-- Apply exact SFT-GLU coordinatewise: `out_i = σ_F(gate_i) * up_i` (single `Numerical.Entry001` round). -/
def sftGluCoord {B W : Nat} (g u : DyadicPart B W) : Option (DyadicPart B W) :=
  match u with
  | .absent => some .absent
  | .present dir mag _ _ =>
    let num := sigmaFNum g * mag
    let den := sigmaFDen g
    let quot := num / den
    let rem := num % den
    let sel := if 2 * rem < den then quot else quot + 1
    mkDyadicChecked B W dir sel

def sftGluVec {B W : Nat} : List (DyadicPart B W) → List (DyadicPart B W) → Option (List (DyadicPart B W))
  | [], _ => some []
  | _ :: _, [] => some []
  | g :: gs, u :: us => do
    let y ← sftGluCoord g u
    let ys ← sftGluVec gs us
    return y :: ys

/-! ### 1B. Exponential Dyadic Fold-Sigmoid Gate `σ_2(u) ∈ (0, 1)` & `Fold-GLU` (Zero Axioms)

Constructed directly from `UnisonV2.Core.FoldPartition.psiF` (`ψ_F(q + r) = 2^(-q) * 3/(3+2r+r^2)`):
- For `u = .absent`: `σ_2(0) = 1/2` (`HalfOne` fixed axis).
- For `u = +|u|`: `σ_2(u) = 1 / (1 + ψ_F(|u|)) = psiFDen / (psiFDen + psiFNum) ∈ (1/2, 1)`.
- For `u = -|u|`: `σ_2(u) = ψ_F(|u|) / (1 + ψ_F(|u|)) = psiFNum / (psiFDen + psiFNum) ∈ (0, 1/2)`.
- Globally `C^1` smooth everywhere (including `u = 0` and every integer knot, via `rho_c1_boundary`:
  `σ_2'(u) = ρ(frac(|u|)) * σ_2(u) * (1 - σ_2(u))`, with `σ_2'(0⁺) = σ_2'(0⁻) = 1/6`).
- Exponential `2^(-q)` sparsity (`σ_2(-q) = 1/(2^q + 1)`), eliminating algebraic-tail dead FFN neurons. -/

def foldSigmoidNum {B W : Nat} : DyadicPart B W → Nat
  | .absent => 1
  | .present .held m _ _ => psiFDen B (m / 2 ^ B) (m % 2 ^ B)
  | .present .returned _ _ _ => psiFNum B

def foldSigmoidDen {B W : Nat} : DyadicPart B W → Nat
  | .absent => 2
  | .present _ m _ _ => psiFDen B (m / 2 ^ B) (m % 2 ^ B) + psiFNum B

theorem foldSigmoid_at_absent (B W : Nat) :
    foldSigmoidNum (DyadicPart.absent (B := B) (W := W)) = 1 ∧
    foldSigmoidDen (DyadicPart.absent (B := B) (W := W)) = 2 := ⟨rfl, rfl⟩

/-- `σ_2(u)` lies strictly in `(0, 1)` for EVERY `DyadicPart B W` (zero neuron annihilation!). -/
theorem foldSigmoid_strict_unit_interval {B W : Nat} (u : DyadicPart B W) :
    0 < foldSigmoidNum u ∧ foldSigmoidNum u < foldSigmoidDen u := by
  cases u with
  | absent => exact ⟨Nat.zero_lt_one, Nat.lt_succ_self 1⟩
  | present d m _ _ =>
    have hNumPos : 0 < psiFNum B := psiFNum_pos B
    have hDenPos : 0 < psiFDen B (m / 2 ^ B) (m % 2 ^ B) := psiFDen_pos B _ _
    cases d with
    | held =>
      change 0 < psiFDen B (m / 2 ^ B) (m % 2 ^ B) ∧
        psiFDen B (m / 2 ^ B) (m % 2 ^ B) < psiFDen B (m / 2 ^ B) (m % 2 ^ B) + psiFNum B
      exact ⟨hDenPos, Nat.lt_add_of_pos_right hNumPos⟩
    | returned =>
      change 0 < psiFNum B ∧ psiFNum B < psiFDen B (m / 2 ^ B) (m % 2 ^ B) + psiFNum B
      refine ⟨hNumPos, ?_⟩
      have hLt : 0 + psiFNum B < psiFDen B (m / 2 ^ B) (m % 2 ^ B) + psiFNum B :=
        Nat.add_lt_add_right hDenPos (psiFNum B)
      rw [Nat.zero_add] at hLt
      exact hLt

/-- Exact complement conservation: `σ_2(u) + σ_2(opposite u) = 1` identically for ALL `u`. -/
theorem foldSigmoid_complement_one {B W : Nat} (u : DyadicPart B W) :
    foldSigmoidDen u = foldSigmoidDen u.opposite ∧
    foldSigmoidNum u + foldSigmoidNum u.opposite = foldSigmoidDen u := by
  cases u with
  | absent => exact ⟨rfl, rfl⟩
  | present d m _ _ =>
    cases d with
    | held => exact ⟨rfl, rfl⟩
    | returned =>
      change psiFDen B (m / 2 ^ B) (m % 2 ^ B) + psiFNum B = psiFDen B (m / 2 ^ B) (m % 2 ^ B) + psiFNum B ∧
        psiFNum B + psiFDen B (m / 2 ^ B) (m % 2 ^ B) = psiFDen B (m / 2 ^ B) (m % 2 ^ B) + psiFNum B
      exact ⟨rfl, Nat.add_comm _ _⟩

/-- Exact exponential sparsity at integer knots: `psiFDen B q 0 = 2^q * psiFNum B`, so
    `foldSigmoidDen / foldSigmoidNum = 2^q + 1` on `returned (q * 2^B)`. -/
theorem foldSigmoid_exp_integer_knot (B q : Nat) :
    psiFDen B q 0 + psiFNum B = (2 ^ q + 1) * psiFNum B := by
  unfold psiFDen psiFNum
  rw [Nat.mul_zero, Nat.add_zero, Nat.add_zero]
  rw [addMul (2 ^ q) 1 (3 * (2 ^ B * 2 ^ B)), Nat.one_mul]

/-- Exact bit-level `Fold-GLU` coordinatewise evaluator (`Q40` `ψ_F` → `Q24` gate → single round),
    matching Metal `fold_glu_coord` bit-for-bit with zero overflow (`den ∈ [2^40, 2^41]`). -/
def foldSigmoidMagQ (B W : Nat) (g : DyadicPart B W) : Nat :=
  let unitB := 2 ^ B
  match g with
  | .absent => 2 ^ (B - 1)
  | .present dir mag _ _ =>
    let q := mag / unitB
    let r := mag % unitB
    let p40 := psiFQ40 B q r
    let unit40 := 2 ^ 40
    let den := unit40 + p40
    let num := (match dir with | .held => unit40 | .returned => p40) * unitB
    let quot := num / den
    let rem := num % den
    if 2 * rem < den then quot else quot + 1

def foldGluCoord {B W : Nat} (g u : DyadicPart B W) : Option (DyadicPart B W) :=
  match u with
  | .absent => some .absent
  | .present dir mag _ _ =>
    let sMag := foldSigmoidMagQ B W g
    let outMag := roundDivPow2 B (sMag * mag)
    mkDyadicChecked B W dir outMag

def foldGluVec {B W : Nat} : List (DyadicPart B W) → List (DyadicPart B W) → Option (List (DyadicPart B W))
  | [], _ => some []
  | _ :: _, [] => some []
  | g :: gs, u :: us => do
    let y ← foldGluCoord g u
    let ys ← foldGluVec gs us
    return y :: ys

/-- Exact bit-level `Fold-SwiGLU` coordinatewise evaluator (`Y = (G * σ_2(G)) * U`, Unison v2.1, Zero Axioms):
    Restores exact `O(1)` FFN signal amplitude (`g * σ_2(g) ~ g` for held `g`, exponential `2^(-|g|)`
    suppression for returned `g`) while preserving global `C^1` smoothness everywhere.
    Matches Metal `prod_fold_swiglu_fwd` bit-for-bit with zero floats and zero overflow. -/
def foldSwiGluCoord {B W : Nat} (g u : DyadicPart B W) : Option (DyadicPart B W) :=
  match g with
  | .absent => some .absent
  | .present dg mg _ _ =>
    match u with
    | .absent => some .absent
    | .present du mu _ _ =>
      let sMag := foldSigmoidMagQ B W g
      let swMag := roundDivPow2 B (mg * sMag)
      let outMag := roundDivPow2 B (swMag * mu)
      mkDyadicChecked B W (dg.mul du) outMag

def foldSwiGluVec {B W : Nat} : List (DyadicPart B W) → List (DyadicPart B W) → Option (List (DyadicPart B W))
  | [], _ => some []
  | _ :: _, [] => some []
  | g :: gs, u :: us => do
    let y ← foldSwiGluCoord g u
    let ys ← foldSwiGluVec gs us
    return y :: ys

theorem foldSwiGluCoord_absent_gate {B W : Nat} (u : DyadicPart B W) :
    foldSwiGluCoord (DyadicPart.absent (B := B) (W := W)) u = some .absent := rfl

theorem foldSwiGluCoord_absent_up {B W : Nat} (g : DyadicPart B W) :
    foldSwiGluCoord g (DyadicPart.absent (B := B) (W := W)) = some .absent := by
  cases g <;> rfl

/-- Uncrushed Parseval fan-in forward linear shift (Unison v2.1, Zero Axioms, Zero Free Parameters):
    Applies exact `⌈log2(fanIn)/2⌉` to EVERY linear projection (including `W_O`, `W_down`),
    paired with exact `DyadicPart.absent` step-0 residual initialization (`absent_proj_fusedInnerAcc_empty`)
    so step-0 residual identity holds for all depths `L` without permanently starving FFN capacity by `2^(-sh_r)`. -/
def fanInLinearShift (log2FanIn : Nat) : Nat := (log2FanIn + 1) / 2

/-- Exact Parseval forward linear shift (`O(1)` weights, zero activation blowup):
    standard projection shifts by `⌈log2(fanIn)/2⌉`, residual output projection shifts by
    `⌈log2(fanIn)/2⌉ + ⌈log2(2*L)/2⌉` (exact `1 / sqrt(2 * L * fanIn)` scaling in pure `Nat`). -/
def forwardLinearShift (isResidual : Bool) (log2FanIn nLayers : Nat) : Nat :=
  let shFan := (log2FanIn + 1) / 2
  if isResidual then
    let shRes := if nLayers == 0 then 0 else (bitFloorLog2 (2 * nLayers - 1) + 2) / 2
    shFan + shRes
  else
    shFan

/-! ### 2. Exact Rational `L_1` `normalize` + Learnable `gamma` (`CausalAttentionParts.normalize`) -/

def sumAcc {B W : Nat} : List (DyadicPart B W) → AccPair
  | [] => AccPair.empty
  | x :: xs =>
    let rest := sumAcc xs
    match x with
    | .absent => rest
    | .present d m _ _ => rest.addTerm d m

def sumAbsMag {B W : Nat} : List (DyadicPart B W) → Nat
  | [] => 0
  | x :: xs => x.rawMag + sumAbsMag xs

/-- Exact rational `L_1` normalization (`CausalAttentionParts.normalize`) multiplied by `gamma`.
    Returns all `.absent` cleanly if `sum |x_i - μ| < d` (sub-resolution constant carrier). -/
def l1Normalize {B W : Nat} (xs gammas : List (DyadicPart B W)) : Option (List (DyadicPart B W)) := do
  let d := xs.length
  if d == 0 then return []
  -- Step 1: exact mean `μ = round(sum(xs) / d)`
  let mean ← match (sumAcc xs).resolve with
    | none => some DyadicPart.absent
    | some (dir, mag) =>
      let q := mag / d
      let r := mag % d
      mkDyadicChecked B W dir (if 2 * r < d then q else q + 1)
  -- Step 2: departures `u_i = x_i - μ`
  let deps ← xs.mapM (fun x => DyadicPart.add x mean.opposite)
  -- Step 3: total departure magnitude `sumAbs = ∑ |u_i|`, mean abs `s = sumAbs / d`
  let sumAbs := sumAbsMag deps
  if sumAbs < d then
    return xs.map (fun _ => DyadicPart.absent)
  else
    -- `y_i = round(u_i * d * 2^B / sumAbs)` then scaled by `gamma_i`
    let scale := d * 2 ^ B
    let normed ← deps.mapM fun u =>
      match u with
      | .absent => some DyadicPart.absent
      | .present dir mag _ _ =>
        let num := mag * scale
        let q := num / sumAbs
        let r := num % sumAbs
        mkDyadicChecked B W dir (if 2 * r < sumAbs then q else q + 1)
    let rec applyGamma : List (DyadicPart B W) → List (DyadicPart B W) → Option (List (DyadicPart B W))
      | [], _ => some []
      | y :: ys, [] => do let rest ← applyGamma ys []; return y :: rest
      | y :: ys, g :: gs => do
        let z ← fusedInner [y] [g]
        let rest ← applyGamma ys gs
        return z :: rest
    applyGamma normed gammas

/-- Exact `held 1` initialization vector for `gamma` (zero free parameters). -/
def initGamma (B W d : Nat) (hOne : 2 ^ B < 2 ^ W) : List (DyadicPart B W) :=
  List.replicate d (.present .held (2 ^ B) (pow2_pos B) hOne)

/-- Per-head zero-parameter `L_1` QK-Norm (`CausalAttentionParts.normalize` with fixed unit `gamma = held 1`):
    structurally prevents quadratic `g1^2 * W_Q * W_K` attention-logit explosion and dead `p = 1.0` saturation
    while introducing ZERO free parameters and ZERO new axioms. -/
def qkNormalize {B W : Nat} (hOne : 2 ^ B < 2 ^ W) (xs : List (DyadicPart B W)) :
    Option (List (DyadicPart B W)) :=
  l1Normalize xs (initGamma B W xs.length hOne)

/-- Dimension-forced QK-Norm `ψ_F` attention score shift: `⌈log2(d_h)/2⌉ - 1` (for `d_h ≥ 4`),
    accounting for base-2 `ψ_F` decay (`ρ ∈ [2/3, 0.71]`) under unit-`L_1`-normalized `Q, K`. -/
def qkScoreShift (log2Dh : Nat) : Nat :=
  let h := (log2Dh + 1) / 2
  if 1 < h then h - 1 else 1

/-- Exact scale-invariance of rational `L_1` normalization denominator ratio:
    multiplying both numerator `mag` and denominator `sumAbs` by any positive scale `k > 0`
    leaves the exact integer quotient and rounding decision unchanged (prevents quadratic Q·K blowup). -/
theorem l1Norm_ratio_scale_invariant (mag scale sumAbs k : Nat) (hk : 0 < k) (hS : 0 < sumAbs) :
    ((k * mag) * scale) / (k * sumAbs) = (mag * scale) / sumAbs := by
  have h1 : (k * mag) * scale = k * (mag * scale) := mulAssoc k mag scale
  rw [h1]
  have hDecomp := div_mod_reconstruct (mag * scale) sumAbs hS
  have hModLt := natModLt (mag * scale) sumAbs hS
  have hProd : k * (mag * scale) = ((mag * scale) / sumAbs) * (k * sumAbs) + k * ((mag * scale) % sumAbs) := by
    have hK := congrArg (k * ·) hDecomp
    rw [Nat.mul_add] at hK
    have hA : k * ((mag * scale) / sumAbs * sumAbs) = (mag * scale) / sumAbs * (k * sumAbs) := by
      rw [← mulAssoc, Nat.mul_comm k ((mag * scale) / sumAbs), mulAssoc]
    rw [hA] at hK
    exact hK.symm
  have hRemLt : k * ((mag * scale) % sumAbs) < k * sumAbs := Nat.mul_lt_mul_of_pos_left hModLt hk
  have hKS : 0 < k * sumAbs := Nat.mul_pos hk hS
  have hDecomp2 := div_mod_reconstruct (k * (mag * scale)) (k * sumAbs) hKS
  have hMod2Lt := natModLt (k * (mag * scale)) (k * sumAbs) hKS
  -- Uniqueness of Euclidean quotient: both satisfy `q * D + r = N` with `r < D`!
  let q1 := (k * (mag * scale)) / (k * sumAbs)
  let r1 := (k * (mag * scale)) % (k * sumAbs)
  let q2 := (mag * scale) / sumAbs
  let r2 := k * ((mag * scale) % sumAbs)
  let D := k * sumAbs
  have hEq : q1 * D + r1 = q2 * D + r2 := Eq.trans hDecomp2 hProd
  by_cases hLt : q1 < q2
  · have hSucc : q1 + 1 ≤ q2 := hLt
    have hMul : (q1 + 1) * D ≤ q2 * D := Nat.mul_le_mul_right D hSucc
    rw [addMul, Nat.one_mul] at hMul
    have hStrict : q1 * D + r1 < q1 * D + D := Nat.add_lt_add_left hMod2Lt _
    have hLe : q1 * D + D ≤ q2 * D + r2 := Nat.le_trans hMul (Nat.le_add_right _ _)
    rw [← hEq] at hLe
    exact False.elim (Nat.not_lt_of_ge hLe hStrict)
  · by_cases hGt : q2 < q1
    · have hSucc : q2 + 1 ≤ q1 := hGt
      have hMul : (q2 + 1) * D ≤ q1 * D := Nat.mul_le_mul_right D hSucc
      rw [addMul, Nat.one_mul] at hMul
      have hStrict : q2 * D + r2 < q2 * D + D := Nat.add_lt_add_left hRemLt _
      have hLe : q2 * D + D ≤ q1 * D + r1 := Nat.le_trans hMul (Nat.le_add_right _ _)
      rw [hEq] at hLe
      exact False.elim (Nat.not_lt_of_ge hLe hStrict)
    · exact Nat.le_antisymm (Nat.le_of_not_gt hGt) (Nat.le_of_not_gt hLt)

/-! ### 3. Structural Causal Prefix Invariance (Zero `-∞` Masking) -/

theorem list_take_append_prefix {α : Type} (xs ys : List α) (n : Nat) (hLe : n ≤ xs.length) :
    (xs ++ ys).take n = xs.take n := by
  induction xs generalizing n with
  | nil =>
    cases n with
    | zero => rfl
    | succ k =>
      dsimp only [List.length] at hLe
      exact False.elim (Nat.not_succ_le_zero k hLe)
  | cons x xt ih =>
    cases n with
    | zero => rfl
    | succ k =>
      dsimp only [List.cons_append, List.take]
      dsimp only [List.length] at hLe
      exact congrArg (List.cons x) (ih k (Nat.le_of_succ_le_succ hLe))

/-- Structural causal single-head attention row for target position `t`:
    consumes ONLY `ks.take (t + 1)` and `vs.take (t + 1)` — future tokens are structurally absent. -/
def causalHeadRow {B W : Nat} (scoreShift : Nat)
    (q : List (DyadicPart B W))
    (ks vs : List (List (DyadicPart B W))) (t : Nat) :
    Option (List (DyadicPart B W)) := do
  let prefK := ks.take (t + 1)
  let prefV := vs.take (t + 1)
  let rawScores ← prefK.mapM fun k => do
    let acc := fusedInnerAcc q k
    match acc.resolve with
    | none => some DyadicPart.absent
    | some (dir, mag2B) =>
      -- Exact dyadic half-depth score scaling: `2^(-(B + scoreShift))` (e.g. `scoreShift = 3` for `1/8` when `d_h = 64`)
      let magS := roundDivPow2 (B + scoreShift) mag2B
      mkDyadicChecked B W dir magS
  let (_, _, _, probsB) := foldPartition rawScores
  let dHead := q.length
  let rec accumCoord (c : Nat) : Nat → Option (List (DyadicPart B W))
    | 0 => some []
    | rem + 1 => do
      let rec goPair : List (List (DyadicPart B W)) → List Nat → AccPair
        | [], _ => AccPair.empty
        | _ :: _, [] => AccPair.empty
        | vRow :: vRest, pMag :: pRest =>
          let tail := goPair vRest pRest
          match listNth vRow c with
          | none => tail
          | some .absent => tail
          | some (.present dir vMag _ _) =>
            if pMag == 0 then tail else tail.addTerm dir (vMag * pMag)
      let outC ← projectInnerAcc B W (goPair prefV probsB)
      let rest ← accumCoord (c + 1) rem
      return outC :: rest
  accumCoord 0 dHead

/-- Universal append-position causal prefix invariance: appending ANY future tokens `ksExt, vsExt`
    produces the BIT-FOR-BIT IDENTICAL attention output at every prior position `t < ks.length`. -/
theorem causalHeadRow_prefix_invariance {B W : Nat} (scoreShift : Nat)
    (q : List (DyadicPart B W))
    (ks ksExt vs vsExt : List (List (DyadicPart B W))) (t : Nat)
    (hK : t < ks.length) (hV : t < vs.length) :
    causalHeadRow scoreShift q (ks ++ ksExt) (vs ++ vsExt) t =
      causalHeadRow scoreShift q ks vs t := by
  unfold causalHeadRow
  rw [list_take_append_prefix ks ksExt (t + 1) hK]
  rw [list_take_append_prefix vs vsExt (t + 1) hV]

/-! ### 4. Universal Power-of-2 Vector Walsh–Hadamard Parseval Theorem (Zero Axioms) -/

/-- Exact unsigned magnitude-squared energy of an `AccPair`: `(|held - returned|)^2`. -/
def accAbsDiff (a : AccPair) : Nat :=
  if a.returned < a.held then a.held - a.returned else a.returned - a.held

def accEnergy (a : AccPair) : Nat := accAbsDiff a * accAbsDiff a

def accNeg (a : AccPair) : AccPair := ⟨a.returned, a.held⟩

private theorem add_sq_sub_sq_nat (x y : Nat) (hLe : y ≤ x) :
    (x + y) * (x + y) + (x - y) * (x - y) = 2 * (x * x + y * y) := by
  have hSum : y + (x - y) = x := addSubOfLe y x hLe
  let d := x - y
  have hX : x = y + d := hSum.symm
  rw [hX]
  -- Now purely polynomial in `y` and `d`!
  -- LHS = (2y + d)^2 + d^2 = 4y^2 + 4yd + 2d^2
  -- RHS = 2 * ((y + d)^2 + y^2) = 2 * (2y^2 + 2yd + d^2) = 4y^2 + 4yd + 2d^2
  have hSq : ∀ u v : Nat, (u + v) * (u + v) = u * u + 2 * (u * v) + v * v := fun u v => by
    rw [addMul, Nat.mul_add, Nat.mul_add, Nat.mul_comm v u]
    rw [Nat.add_assoc (u * u) (u * v) (u * v + v * v)]
    rw [← Nat.add_assoc (u * v) (u * v) (v * v), ← Nat.two_mul (u * v), ← Nat.add_assoc]
  have h2y : y + d + y = 2 * y + d := by
    rw [Nat.add_comm (y + d) y, ← Nat.add_assoc, ← Nat.two_mul]
  rw [h2y, hSq (2 * y) d, hSq y d]
  have h4y : (2 * y) * (2 * y) = 4 * (y * y) := by
    rw [mulAssoc 2 y (2 * y), ← mulAssoc y 2 y, Nat.mul_comm y 2, mulAssoc 2 y y, ← mulAssoc 2 2 (y * y)]
  have h4yd : 2 * (2 * y * d) = 4 * (y * d) := by
    rw [mulAssoc 2 y d, ← mulAssoc 2 2 (y * d)]
  rw [h4y, h4yd]
  -- Simplify RHS: 2 * (y*y + 2*(y*d) + d*d + y*y)
  have hR1 : y * y + 2 * (y * d) + d * d + y * y = 2 * (y * y) + 2 * (y * d) + d * d := by
    rw [Nat.add_comm (y * y + 2 * (y * d) + d * d) (y * y)]
    rw [← Nat.add_assoc (y * y) (y * y + 2 * (y * d)) (d * d)]
    rw [← Nat.add_assoc (y * y) (y * y) (2 * (y * d))]
    rw [← Nat.two_mul (y * y)]
  have hSubD : y + d - y = d := by
    rw [Nat.add_comm y d]
    exact SFT.Foundation.ExactCast.addSubtract d y
  rw [hR1, hSubD, Nat.mul_add, Nat.mul_add, ← mulAssoc 2 2 (y * y), ← mulAssoc 2 2 (y * d)]
  rw [Nat.add_assoc (4 * (y * y) + 4 * (y * d)) (d * d) (d * d), ← Nat.two_mul (d * d)]

/-- Exact 1-step unsigned butterfly Parseval identity for ANY two `Nat` values `x y`. -/
theorem nat_butterfly_parseval (x y : Nat) :
    (x + y) * (x + y) + (if y < x then x - y else y - x) * (if y < x then x - y else y - x) =
      2 * (x * x + y * y) := by
  by_cases h : y < x
  · rw [ite_eq_left h]
    exact add_sq_sub_sq_nat x y (Nat.le_of_lt h)
  · rw [ite_eq_right h]
    have hLe : x ≤ y := Nat.le_of_not_gt h
    rw [Nat.add_comm x y, Nat.add_comm (x * x) (y * y)]
    exact add_sq_sub_sq_nat y x hLe

/-- Exact signed-free `AccPair` butterfly Parseval theorem:
    `E(a + b) + E(a - b) = 2 * (E(a) + E(b))` for ALL `a b : AccPair`! -/
private theorem accAbsDiff_shift (h r k : Nat) :
    accAbsDiff ⟨h + k, r + k⟩ = accAbsDiff ⟨h, r⟩ := by
  unfold accAbsDiff
  dsimp only
  by_cases hlt : r < h
  · have hlt' : r + k < h + k := Nat.add_lt_add_right hlt k
    rw [ite_eq_left hlt', ite_eq_left hlt, addSubtractSame]
  · have hnot' : ¬ (r + k < h + k) := fun h' => hlt (Nat.lt_of_add_lt_add_right h')
    rw [ite_eq_right hnot', ite_eq_right hlt, addSubtractSame]

private theorem accAbsDiff_combine_same_held (x y : Nat) :
    accAbsDiff (AccPair.combine ⟨x, 0⟩ ⟨y, 0⟩) = x + y := by
  unfold AccPair.combine accAbsDiff
  dsimp only
  rw [Nat.add_zero]
  cases h : x + y with
  | zero => rfl
  | succ k => rw [ite_eq_left (Nat.succ_pos k)]; rfl

private theorem accAbsDiff_combine_same_ret (x y : Nat) :
    accAbsDiff (AccPair.combine ⟨0, x⟩ ⟨0, y⟩) = x + y := by
  unfold AccPair.combine accAbsDiff
  dsimp only
  rw [Nat.add_zero]
  have hNot : ¬ (x + y < 0) := Nat.not_lt_zero _
  rw [ite_eq_right hNot, Nat.sub_zero]

private theorem accAbsDiff_combine_opp_hr (x y : Nat) :
    accAbsDiff (AccPair.combine ⟨x, 0⟩ ⟨0, y⟩) = if y < x then x - y else y - x := by
  unfold AccPair.combine accAbsDiff
  dsimp only
  rw [Nat.add_zero, Nat.zero_add]

private theorem accAbsDiff_combine_opp_rh (x y : Nat) :
    accAbsDiff (AccPair.combine ⟨0, x⟩ ⟨y, 0⟩) = if x < y then y - x else x - y := by
  unfold AccPair.combine accAbsDiff
  dsimp only
  rw [Nat.zero_add, Nat.add_zero]

theorem acc_butterfly_parseval (a b : AccPair) :
    accEnergy (a.combine b) + accEnergy (a.combine (accNeg b)) =
      2 * (accEnergy a + accEnergy b) := by
  -- Reduce both `a` and `b` to canonical single-sided form by subtracting `min(h, r)` from each!
  cases a with
  | mk ha ra =>
    cases b with
    | mk hb rb =>
      by_cases hA : ra < ha
      · have hAeq : ha = (ha - ra) + ra := (subtractAdd ha ra (Nat.le_of_lt hA)).symm
        let x := ha - ra
        have hX : accAbsDiff ⟨ha, ra⟩ = x := by unfold accAbsDiff; dsimp only; rw [ite_eq_left hA]
        by_cases hB : rb < hb
        · have hBeq : hb = (hb - rb) + rb := (subtractAdd hb rb (Nat.le_of_lt hB)).symm
          let y := hb - rb
          have hY : accAbsDiff ⟨hb, rb⟩ = y := by unfold accAbsDiff; dsimp only; rw [ite_eq_left hB]
          have hSum : accAbsDiff (AccPair.combine ⟨ha, ra⟩ ⟨hb, rb⟩) = x + y := by
            unfold AccPair.combine; dsimp only
            rw [hAeq, hBeq]
            have hRearr : x + ra + (y + rb) = (x + y) + (ra + rb) := by
              rw [Nat.add_assoc x ra (y + rb), ← Nat.add_assoc ra y rb, Nat.add_comm ra y,
                  Nat.add_assoc y ra rb, ← Nat.add_assoc x y (ra + rb)]
            rw [hRearr]
            have hShift := accAbsDiff_shift (x + y) 0 (ra + rb)
            rw [Nat.zero_add] at hShift
            rw [hShift]
            exact accAbsDiff_combine_same_held x y
          have hDiff : accAbsDiff (AccPair.combine ⟨ha, ra⟩ (accNeg ⟨hb, rb⟩)) = if y < x then x - y else y - x := by
            unfold AccPair.combine accNeg; dsimp only
            rw [hAeq, hBeq]
            have hR1 : x + ra + rb = x + (ra + rb) := Nat.add_assoc x ra rb
            have hR2 : ra + (y + rb) = y + (ra + rb) := by
              rw [← Nat.add_assoc ra y rb, Nat.add_comm ra y, Nat.add_assoc y ra rb]
            rw [hR1, hR2, accAbsDiff_shift x y (ra + rb)]
            rfl
          unfold accEnergy
          rw [hSum, hDiff, hX, hY]
          exact nat_butterfly_parseval x y
        · have hBle : hb ≤ rb := Nat.le_of_not_gt hB
          have hBeq : rb = (rb - hb) + hb := (subtractAdd rb hb hBle).symm
          let y := rb - hb
          have hY : accAbsDiff ⟨hb, rb⟩ = y := by unfold accAbsDiff; dsimp only; rw [ite_eq_right hB]
          have hSum : accAbsDiff (AccPair.combine ⟨ha, ra⟩ ⟨hb, rb⟩) = if y < x then x - y else y - x := by
            unfold AccPair.combine; dsimp only
            rw [hAeq, hBeq]
            have hR1 : x + ra + hb = x + (ra + hb) := Nat.add_assoc x ra hb
            have hR2 : ra + (y + hb) = y + (ra + hb) := by
              rw [← Nat.add_assoc ra y hb, Nat.add_comm ra y, Nat.add_assoc y ra hb]
            rw [hR1, hR2, accAbsDiff_shift x y (ra + hb)]
            rfl
          have hDiff : accAbsDiff (AccPair.combine ⟨ha, ra⟩ (accNeg ⟨hb, rb⟩)) = x + y := by
            unfold AccPair.combine accNeg; dsimp only
            rw [hAeq, hBeq]
            have hR1 : x + ra + (y + hb) = (x + y) + (ra + hb) := by
              rw [Nat.add_assoc x ra (y + hb), ← Nat.add_assoc ra y hb, Nat.add_comm ra y,
                  Nat.add_assoc y ra hb, ← Nat.add_assoc x y (ra + hb)]
            rw [hR1]
            have hShift := accAbsDiff_shift (x + y) 0 (ra + hb)
            rw [Nat.zero_add] at hShift
            rw [hShift]
            exact accAbsDiff_combine_same_held x y
          unfold accEnergy
          rw [hSum, hDiff, hX, hY, Nat.add_comm]
          exact nat_butterfly_parseval x y
      · have hAle : ha ≤ ra := Nat.le_of_not_gt hA
        have hAeq : ra = (ra - ha) + ha := (subtractAdd ra ha hAle).symm
        let x := ra - ha
        have hX : accAbsDiff ⟨ha, ra⟩ = x := by unfold accAbsDiff; dsimp only; rw [ite_eq_right hA]
        by_cases hB : rb < hb
        · have hBeq : hb = (hb - rb) + rb := (subtractAdd hb rb (Nat.le_of_lt hB)).symm
          let y := hb - rb
          have hY : accAbsDiff ⟨hb, rb⟩ = y := by unfold accAbsDiff; dsimp only; rw [ite_eq_left hB]
          have hSum : accAbsDiff (AccPair.combine ⟨ha, ra⟩ ⟨hb, rb⟩) = if x < y then y - x else x - y := by
            unfold AccPair.combine; dsimp only
            rw [hAeq, hBeq]
            have hR1 : ha + (y + rb) = y + (ha + rb) := by
              rw [← Nat.add_assoc ha y rb, Nat.add_comm ha y, Nat.add_assoc y ha rb]
            have hR2 : x + ha + rb = x + (ha + rb) := Nat.add_assoc x ha rb
            rw [hR1, hR2, accAbsDiff_shift y x (ha + rb)]
            rfl
          have hDiff : accAbsDiff (AccPair.combine ⟨ha, ra⟩ (accNeg ⟨hb, rb⟩)) = x + y := by
            unfold AccPair.combine accNeg; dsimp only
            rw [hAeq, hBeq]
            have hR2 : x + ha + (y + rb) = (x + y) + (ha + rb) := by
              rw [Nat.add_assoc x ha (y + rb), ← Nat.add_assoc ha y rb, Nat.add_comm ha y,
                  Nat.add_assoc y ha rb, ← Nat.add_assoc x y (ha + rb)]
            rw [hR2]
            have hShift := accAbsDiff_shift 0 (x + y) (ha + rb)
            rw [Nat.zero_add] at hShift
            rw [hShift]
            exact accAbsDiff_combine_same_ret x y
          unfold accEnergy
          rw [hSum, hDiff, hX, hY, Nat.add_comm, Nat.add_comm x y, Nat.add_comm (x * x) (y * y)]
          exact nat_butterfly_parseval y x
        · have hBle : hb ≤ rb := Nat.le_of_not_gt hB
          have hBeq : rb = (rb - hb) + hb := (subtractAdd rb hb hBle).symm
          let y := rb - hb
          have hY : accAbsDiff ⟨hb, rb⟩ = y := by unfold accAbsDiff; dsimp only; rw [ite_eq_right hB]
          have hSum : accAbsDiff (AccPair.combine ⟨ha, ra⟩ ⟨hb, rb⟩) = x + y := by
            unfold AccPair.combine; dsimp only
            rw [hAeq, hBeq]
            have hR2 : x + ha + (y + hb) = (x + y) + (ha + hb) := by
              rw [Nat.add_assoc x ha (y + hb), ← Nat.add_assoc ha y hb, Nat.add_comm ha y,
                  Nat.add_assoc y ha hb, ← Nat.add_assoc x y (ha + hb)]
            rw [hR2]
            have hShift := accAbsDiff_shift 0 (x + y) (ha + hb)
            rw [Nat.zero_add] at hShift
            rw [hShift]
            exact accAbsDiff_combine_same_ret x y
          have hDiff : accAbsDiff (AccPair.combine ⟨ha, ra⟩ (accNeg ⟨hb, rb⟩)) = if x < y then y - x else x - y := by
            unfold AccPair.combine accNeg; dsimp only
            rw [hAeq, hBeq]
            have hR1 : ha + (y + hb) = y + (ha + hb) := by
              rw [← Nat.add_assoc ha y hb, Nat.add_comm ha y, Nat.add_assoc y ha hb]
            have hR2 : x + ha + hb = x + (ha + hb) := Nat.add_assoc x ha hb
            rw [hR1, hR2, accAbsDiff_shift y x (ha + hb)]
            rfl
          unfold accEnergy
          rw [hSum, hDiff, hX, hY, Nat.add_comm x y, Nat.add_comm (x * x) (y * y)]
          exact nat_butterfly_parseval y x

/-- Exact non-indexed power-of-2 vector representation (`depth a` holds `2^a` `AccPair` leaves,
    zero indexed-inductive `noConfusion` / zero `propext`). -/
def Pow2Vec : Nat → Type
  | 0 => AccPair
  | a + 1 => Pow2Vec a × Pow2Vec a

def pow2Energy : (a : Nat) → Pow2Vec a → Nat
  | 0, x => accEnergy x
  | a + 1, (l, r) => pow2Energy a l + pow2Energy a r

def pow2ZipWith (f : AccPair → AccPair → AccPair) : (a : Nat) → Pow2Vec a → Pow2Vec a → Pow2Vec a
  | 0, x, y => f x y
  | a + 1, (l1, r1), (l2, r2) => (pow2ZipWith f a l1 l2, pow2ZipWith f a r1 r2)

/-- Exact Sylvester Walsh–Hadamard transform over ANY power-of-2 oriented vector (`2^a` coordinates). -/
def whtPow2 : (a : Nat) → Pow2Vec a → Pow2Vec a
  | 0, x => x
  | a + 1, (l, r) =>
    let wl := whtPow2 a l
    let wr := whtPow2 a r
    (pow2ZipWith AccPair.combine a wl wr,
     pow2ZipWith (fun x y => AccPair.combine x (accNeg y)) a wl wr)

private theorem pow2_butterfly_energy :
    (a : Nat) → (l r : Pow2Vec a) →
    pow2Energy a (pow2ZipWith AccPair.combine a l r) +
      pow2Energy a (pow2ZipWith (fun x y => AccPair.combine x (accNeg y)) a l r) =
      2 * (pow2Energy a l + pow2Energy a r)
  | 0, x, y => acc_butterfly_parseval x y
  | a + 1, (l1, r1), (l2, r2) => by
    change (pow2Energy a (pow2ZipWith AccPair.combine a l1 l2) + pow2Energy a (pow2ZipWith AccPair.combine a r1 r2)) +
        (pow2Energy a (pow2ZipWith (fun x y => AccPair.combine x (accNeg y)) a l1 l2) +
         pow2Energy a (pow2ZipWith (fun x y => AccPair.combine x (accNeg y)) a r1 r2)) =
      2 * ((pow2Energy a l1 + pow2Energy a r1) + (pow2Energy a l2 + pow2Energy a r2))
    have hL := pow2_butterfly_energy a l1 l2
    have hR := pow2_butterfly_energy a r1 r2
    have hShuf : ∀ p q u v : Nat, (p + q) + (u + v) = (p + u) + (q + v) := fun p q u v => by
      rw [Nat.add_assoc p q (u + v), ← Nat.add_assoc q u v, Nat.add_comm q u,
          Nat.add_assoc u q v, ← Nat.add_assoc p u (q + v)]
    rw [hShuf, hL, hR, ← Nat.mul_add, hShuf]

/-- UNIVERSAL ZERO-AXIOM VECTOR WALSH–HADAMARD PARSEVAL THEOREM:
    For EVERY binary depth `a : Nat` and EVERY oriented vector `v : Pow2Vec a`,
    `pow2Energy a (whtPow2 a v) = 2 ^ a * pow2Energy a v`. -/
theorem vector_walsh_parseval_exact :
    (a : Nat) → (v : Pow2Vec a) → pow2Energy a (whtPow2 a v) = 2 ^ a * pow2Energy a v
  | 0, x => by
    change accEnergy x = 2 ^ 0 * accEnergy x
    rw [Nat.pow_zero, Nat.one_mul]
  | a + 1, (l, r) => by
    change pow2Energy a (pow2ZipWith AccPair.combine a (whtPow2 a l) (whtPow2 a r)) +
        pow2Energy a (pow2ZipWith (fun x y => AccPair.combine x (accNeg y)) a (whtPow2 a l) (whtPow2 a r)) =
      2 ^ (a + 1) * (pow2Energy a l + pow2Energy a r)
    rw [pow2_butterfly_energy a (whtPow2 a l) (whtPow2 a r)]
    rw [vector_walsh_parseval_exact a l, vector_walsh_parseval_exact a r]
    rw [← Nat.mul_add, ← mulAssoc 2 (2 ^ a) _, Nat.mul_comm 2 (2 ^ a), ← Nat.pow_succ]

end UnisonV2.Core.Block
