/-
  SFT.EchoContributions.CassiniUnbounded

  The general unbounded Cassini/Wronskian identity for the golden
  (all-unit continued-fraction) convergent sequence, proved for EVERY
  depth at once by structural induction, closing the gap explicitly
  deferred by the bounded census EchoSFT.CassiniCensus (depths 0..255).

  Built directly on sealed SFT.Foundation.Root (the
  SFT-ROOT-THERE-IS-NO-NOTHING presentation partition, imported and
  kernel-referenced below), the sealed continued-fraction correspondence
  SFT.MathematicsTranslation.Arithmetic.continuedFraction of claim
  SFT-MATH-ARITH-CONTINUED-FRACTION-009 (bridged below by exact
  kernel-evaluated census on the golden convergent pairs), and the
  zero-axiom reflective normalizer from SFT.EchoContributions.Prelude;
  the single polynomial induction step is discharged by int_ring_eq.
  No ring tactic, no omega, no classical choice, no floats, no sorry,
  no free parameters.

  Statements:
    wronskian n = fibI (n+2) * fibI n - fibI (n+1) * fibI (n+1)
    cassini_unbounded (n) : wronskian n = -(alt n),   alt = (-1)^n
    wronskian_ne_zero (n) : wronskian n ≠ 0
  hence consecutive convergent pairs (fibI (n+2), fibI (n+1)) always form
  a unimodular pair: their cross product differs by exactly one, at every
  depth, over the integers (sign-carrying), not just a bounded census.

  Section 6 adds the sealed continued-fraction bridge: for every golden
  convergent pair (fibN (n+3), fibN (n+2)) in the registered table
  (depths 0..7, up to 55/34), the sealed function
  SFT.MathematicsTranslation.Arithmetic.continuedFraction returns exactly
  the all-unit expansion List.replicate n 1 ++ [2], kernel-decided pair by
  pair, and no other quotient list occurs.
-/

import SFT.Foundation.Root
import SFT.MathematicsTranslation.ArithmeticOperations
import SFT.EchoContributions.Prelude

set_option maxRecDepth 1000000

namespace SFT.EchoContributions.CassiniUnbounded

open SFT.EchoContributions.Prelude

/-! ## 1. The integer recurrence and the alternating sign sequence -/

/-- Fibonacci recurrence over the integers (sign-carrying domain). -/
def fibI : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fibI (n + 1) + fibI n

/-- The exact alternating sequence (-1)^n, defined structurally with zero
    dependence on monoid power lemmas. -/
def alt : Nat → Int
  | 0 => 1
  | k + 1 => -(alt k)

/-- The Cassini Wronskian at depth n. -/
def wronskian (n : Nat) : Int := fibI (n + 2) * fibI n - fibI (n + 1) * fibI (n + 1)

/-! ## 2. The single polynomial induction step via the reflective normalizer -/

/-- Valuation sending variable 0 to `fibI n` and variable 1 to `fibI (n+1)`;
    both unfold definitionally for literal variable indices. -/
def rhoStep (n : Nat) : Nat → Int
  | 0 => fibI n
  | 1 => fibI (n + 1)
  | _ => 0

/-- LHS polynomial: ((F(n+1) + F(n)) + F(n+1)) * F(n+1) - (F(n+1) + F(n))^2,
    which is judgmentally `wronskian (n+1)` after the definitional
    Fibonacci recurrences unfold. -/
def lhsE : IExpr :=
  .sub
    (.mul (.add (.add (.var 1) (.var 0)) (.var 1)) (.var 1))
    (.mul (.add (.var 1) (.var 0)) (.add (.var 1) (.var 0)))

/-- RHS polynomial: -((F(n+1) + F(n)) * F(n) - F(n+1)^2),
    judgmentally `-(wronskian n)`. -/
def rhsE : IExpr :=
  .neg (.sub (.mul (.add (.var 1) (.var 0)) (.var 0)) (.mul (.var 1) (.var 1)))

/-- One-line unbounded induction step: the Wronskian negates at every
    successor depth. The normalization certificate is `rfl`; the kernel
    computes both normal forms to identical canonical sorted polynomials. -/
theorem wronskian_neg_step (n : Nat) : wronskian (n + 1) = -(wronskian n) :=
  int_ring_eq (rhoStep n) lhsE rhsE rfl

/-! ## 3. The general theorem, every depth at once -/

theorem cassini_unbounded (n : Nat) : wronskian n = -(alt n) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [wronskian_neg_step, ih]
    rfl

/-- The alternating sequence never vanishes, by Int constructor analysis. -/
theorem alt_ne_zero (n : Nat) : alt n ≠ 0 := by
  induction n with
  | zero => intro h; exact absurd h (by decide)
  | succ k ih =>
    intro h
    change -alt k = 0 at h
    cases hk : alt k with
    | ofNat p =>
      cases p with
      | zero => exact absurd hk ih
      | succ p =>
        rw [hk] at h
        cases h
    | negSucc p =>
      rw [hk] at h
      cases h

theorem neg_ne_zero {a : Int} (h : a ≠ 0) : -a ≠ 0 := by
  cases a with
  | ofNat p =>
    cases p with
    | zero => change (0 : Int) ≠ 0; exact absurd rfl h
    | succ p => intro hn; cases hn
  | negSucc p => intro hn; cases hn

/-- The Wronskian is never zero at any depth: every convergent pair
    (fibI (n+2), fibI (n+1)) is a unimodular integer pair. -/
theorem wronskian_ne_zero (n : Nat) : wronskian n ≠ 0 := by
  intro h
  rw [cassini_unbounded n] at h
  exact neg_ne_zero (alt_ne_zero n) h

/-! ## 4. Exact kernel witnesses (subtraction-free directions shown both ways) -/

theorem wronskian_even_ten : fibI 12 * fibI 10 = fibI 11 * fibI 11 - 1 := by decide
theorem wronskian_odd_eleven : fibI 13 * fibI 11 = fibI 12 * fibI 12 + 1 := by decide

/-! ## 5. Sealed SFT root grounding: the presentation partition seeds the recurrence -/

/-- The complete root census: of the two presentation candidates, exactly
    the presented occurrence survives, and its registered identifier is the
    survivor string. Kernel-evaluated over sealed SFT definitions. -/
theorem root_survivor_census :
    List.map SFT.Foundation.Root.candidateId
      (List.filter SFT.Foundation.Root.survives SFT.Foundation.Root.candidates)
      = ["presented-occurrence"] := rfl

/-- The survivor count of the sealed root partition is exactly the second
    seed of this very recurrence: one survivor = F(2) over Int. -/
theorem root_survivor_seeds_recurrence :
    (Int.ofNat
      (List.length (List.filter SFT.Foundation.Root.survives SFT.Foundation.Root.candidates))
      : Int) = fibI 2 := rfl

/-- Reuse of the sealed uniqueness theorem at this layer. -/
theorem root_survivor_unique (c : SFT.Foundation.Root.Candidate) :
    SFT.Foundation.Root.survives c = true ↔ c = SFT.Foundation.Root.survivor :=
  SFT.Foundation.Root.uniqueSurvivor c

/-! ## 6. Sealed continued-fraction bridge: golden convergent exact census -/

/-- Natural-number Fibonacci companion of `fibI`, matching the sealed
    `quotients`/`continuedFraction` domain (Nat). -/
def fibN : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fibN (n + 1) + fibN n

/-- The two recurrences agree: fibI is exactly the Int lift of fibN. -/
theorem fibI_eq_ofNat_fibN (n : Nat) :
    fibI n = (fibN n : Int) ∧ fibI (n + 1) = (fibN (n + 1) : Int) := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    change fibI (k + 1) + fibI k = (fibN (k + 2) : Int)
    rw [ih.1, ih.2]
    rfl

/-- The golden convergent table: consecutive pairs (fibN (n+3), fibN (n+2))
    for depths 0..7 (up to 55/34), each paired with its claimed all-unit
    expansion `List.replicate n 1 ++ [2]`. -/
def goldenTable : List (Nat × Nat × List Nat) :=
  (List.range 8).map (fun n => (fibN (n + 3), fibN (n + 2), List.replicate n 1 ++ [2]))

/-- The complete sealed census, kernel-evaluated: applying the sealed
    continued-fraction correspondence
    `SFT.MathematicsTranslation.Arithmetic.continuedFraction` of
    SFT-MATH-ARITH-CONTINUED-FRACTION-009 to every golden convergent pair
    of the table reproduces exactly the all-unit expansions. -/
theorem golden_cf_census :
    goldenTable.map (fun t => SFT.MathematicsTranslation.Arithmetic.continuedFraction t.1 t.2.1)
      = goldenTable.map (fun t => t.2.2) := by decide

/-- The exact sealed correspondence at every table position: for every
    golden triple, the sealed continued-fraction expansion of the pair
    equals its claimed all-unit list — at each position, no other quotient
    list is possible. -/
theorem golden_cf_exact_at :
    ∀ t ∈ goldenTable,
      SFT.MathematicsTranslation.Arithmetic.continuedFraction t.1 t.2.1 = t.2.2 := by decide

/-- Explicit-argument corollary over the sealed carrier. -/
theorem golden_cf_at (t : Nat × Nat × List Nat) (h : t ∈ goldenTable) :
    SFT.MathematicsTranslation.Arithmetic.continuedFraction t.1 t.2.1 = t.2.2 :=
  golden_cf_exact_at t h

/-- Exact kernel-computed instance of the sealed bridge at depth 3:
    the golden convergent 8/5 expands to [1,1,1,2]. -/
theorem continuedFraction_golden_witness :
    SFT.MathematicsTranslation.Arithmetic.continuedFraction 8 5 = [1,1,1,2] := rfl

end SFT.EchoContributions.CassiniUnbounded
