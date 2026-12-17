/-
  SFT.EchoContributions.FibonacciTiling

  The Fibonacci square-tiling identity, unbounded:

      Σ_{i=1..n} F(i)² = F(n) · F(n+1)   for EVERY n at once,

  over the sign-carrying integers, proved by a single structural induction
  whose algebraic content is discharged by the zero-axiom reflective
  normalizer SFT.EchoContributions.Prelude.int_ring_eq. No ring tactic,
  no omega, no classical choice, no floats, no sorry, no free parameters.

  Companion results: the exact doubling pair

      F(2n)   = F(n)  · (F(n+1) + F(n+1) − F(n))
      F(2n+1) = F(n+1)² + F(n)²

  and kernel-verified bridge theorems tying the unbounded sequence to the
  SEALED registered recurrence window SFT.MathematicsTranslation.Arithmetic.sequence
  of SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014, showing that window is exactly
  the prefix of the unbounded sequence, is termwise positive, and satisfies
  the tiling law at its top edge.
-/

import SFT.MathematicsTranslation.ArithmeticOperations
import SFT.EchoContributions.Prelude

set_option maxRecDepth 1000000

namespace SFT.EchoContributions.FibonacciTiling

open SFT.EchoContributions.Prelude

/-! ## 1. The integer recurrence and the square accumulator -/

/-- Fibonacci recurrence over the integers (sign-carrying domain). -/
def fibI : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fibI (n + 1) + fibI n

/-- Prefix sum of Fibonacci squares: sumSq n = Σ_{i=1..n} F(i)². -/
def sumSq : Nat → Int
  | 0 => 0
  | k + 1 => sumSq k + fibI (k + 1) * fibI (k + 1)

theorem sumSq_succ (k : Nat) :
    sumSq (k + 1) = sumSq k + fibI (k + 1) * fibI (k + 1) := rfl

/-! ## 2. The tiling polynomial step via the reflective normalizer -/

/-- Valuation sending variable 0 to F(n) and variable 1 to F(n+1). -/
def rho (n : Nat) : Nat → Int
  | 0 => fibI n
  | 1 => fibI (n + 1)
  | _ => 0

/-- LHS polynomial after the induction hypothesis: F(n)·F(n+1) + F(n+1)². -/
def lhsP : IExpr :=
  .add (.mul (.var 0) (.var 1)) (.mul (.var 1) (.var 1))

/-- RHS polynomial: F(n+1) · (F(n+1) + F(n)), judgmentally F(n+1)·F(n+2). -/
def rhsP : IExpr :=
  .mul (.var 1) (.add (.var 1) (.var 0))

/-- The unbounded square-tiling identity, every n at once. -/
theorem tiling_sum_squares (n : Nat) : sumSq n = fibI n * fibI (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [sumSq_succ, ih]
    exact int_ring_eq (rho k) lhsP rhsP rfl

/-! ## 3. Exact doubling formulas -/

def rhoD (n : Nat) : Nat → Int := rho n

def sq0 : IExpr := .mul (.var 0) (.var 0)
def sq1 : IExpr := .mul (.var 1) (.var 1)
/-- F(n) · (F(n+1) + F(n+1) − F(n)) written numeral-free. -/
def crossA : IExpr :=
  .mul (.var 0) (.sub (.add (.var 1) (.var 1)) (.var 0))

/-- LHS of doubling A after the IH: F(2k+1) + F(2k). -/
def lhsA : IExpr := .add (.add sq1 sq0) crossA

/-- RHS of doubling A: F(k+1) · (F(k+2) + F(k+2) − F(k+1)). -/
def rhsA : IExpr :=
  .mul (.var 1) (.sub (.add (.add (.var 1) (.var 0)) (.add (.var 1) (.var 0))) (.var 1))

/-- LHS of doubling B: (F(2k+1) + F(2k)) + F(2k+1). -/
def lhsB : IExpr := .add (.add (.add sq1 sq0) crossA) (.add sq1 sq0)

/-- RHS of doubling B: (F(k+1) + F(k))² + F(k+1)², matching the definitional
    unfold fibI (k+1+1) ≡ fibI (k+1) + fibI k. -/
def rhsB : IExpr :=
  .add (.mul (.add (.var 1) (.var 0)) (.add (.var 1) (.var 0))) sq1

/-- The exact doubling pair, both halves for every n at once. -/
theorem doubling (n : Nat) :
    fibI (2 * n) = fibI n * (fibI (n + 1) + fibI (n + 1) - fibI n) ∧
    fibI (2 * n + 1) = fibI (n + 1) * fibI (n + 1) + fibI n * fibI n := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    cases ih with
    | intro ha hb =>
      constructor
      · rw [Nat.mul_succ]
        show fibI (2 * k + 1) + fibI (2 * k)
             = fibI (k + 1) * ((fibI (k + 1) + fibI k) + (fibI (k + 1) + fibI k) - fibI (k + 1))
        rw [hb, ha]
        exact int_ring_eq (rhoD k) lhsA rhsA rfl
      · rw [Nat.mul_succ]
        show (fibI (2 * k + 1) + fibI (2 * k)) + fibI (2 * k + 1)
             = (fibI (k + 1) + fibI k) * (fibI (k + 1) + fibI k)
               + fibI (k + 1) * fibI (k + 1)
        rw [hb, ha]
        exact int_ring_eq (rhoD k) lhsB rhsB rfl

/-- The square-sum corollary: F(n)² + F(n+1)² is the odd-indexed F(2n+1),
    using only the zero-axiom Prelude commutativity of Int addition. -/
theorem square_add_square (n : Nat) :
    fibI n * fibI n + fibI (n + 1) * fibI (n + 1) = fibI (2 * n + 1) := by
  cases doubling n with
  | intro _ hb => rw [hb, int_add_comm]

/-! ## 4. Kernel witnesses -/

/-- The tiling law at depth 8: 1+1+4+9+25+64+169+441 = 714 = F(8)·F(9). -/
theorem tiling_witness : sumSq 8 = 714 := by decide

/-- Doubling witness: F(20) = 6765. -/
theorem doubling_witness : fibI 20 = 6765 := by decide

/-! ## 5. Bridge to the sealed SFT recurrence window -/

/-- The unbounded sequence's first ten positive terms are EXACTLY the sealed
    registered window SFT.MathematicsTranslation.Arithmetic.sequence of
    SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014 (kernel-evaluated both sides). -/
theorem sealed_window_is_my_prefix :
    (List.range 10).map (fun i => fibI (i + 1)) =
      SFT.MathematicsTranslation.Arithmetic.sequence.map Int.ofNat := by decide

/-- Every term of the sealed window is strictly positive: closed census,
    decided by the kernel over the sealed list. -/
theorem sealed_window_all_positive :
    ∀ x ∈ SFT.MathematicsTranslation.Arithmetic.sequence, 0 < x := by decide

/-- Universal corollary over the sealed carrier. -/
theorem sealed_window_positive (x : Nat)
    (h : x ∈ SFT.MathematicsTranslation.Arithmetic.sequence) : 0 < x :=
  sealed_window_all_positive x h

/-- The tiling law instantiated ON the sealed carrier: the sum of the squares
    of the sealed window's terms equals F(10)·F(11) = 4895. -/
theorem tiling_on_sealed_window :
    (SFT.MathematicsTranslation.Arithmetic.sequence.map (fun x => Int.ofNat (x * x))).sum
      = fibI 10 * fibI 11 := by decide

end SFT.EchoContributions.FibonacciTiling
