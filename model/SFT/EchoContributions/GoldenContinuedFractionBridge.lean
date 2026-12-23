import SFT.MathematicsTranslation.ArithmeticOperations
import SFT.EchoContributions.NatPrelude

set_option maxRecDepth 1000000
set_option maxHeartbeats 2000000

namespace SFT.EchoContributions.GoldenContinuedFractionBridge

open SFT.MathematicsTranslation.Arithmetic
open SFT.EchoContributions.Prelude
open SFT.EchoContributions.NatPrelude

private theorem le_add_right (a b : Nat) : a ≤ a + b := by
  induction b with
  | zero => exact Nat.le_refl a
  | succ b ih => exact Nat.le_succ_of_le ih

private theorem add_lt_add_right {a b : Nat} (h : a < b) (c : Nat) : a + c < b + c := by
  induction c with
  | zero => exact h
  | succ c ih => exact Nat.succ_lt_succ ih

private theorem add_right_cancel {a b c : Nat} (h : a + c = b + c) : a = b := by
  induction c with
  | zero => exact h
  | succ c ih => exact ih (Nat.succ.inj h)

private theorem div_mod_add_of_lt {b r : Nat} (hr : 0 < r) (hrb : r < b) :
    (b + r) / b = 1 ∧ (b + r) % b = r := by
  have hb : 0 < b := Nat.lt_trans hr hrb
  have hmodlt : (b + r) % b < b := Nat.mod_lt _ hb
  have heq := SFT.Host.NatFraction.remainder_add_mul_quotient (b + r) b hb
  have hq0 : (b + r) / b ≠ 0 := by
    intro hq
    rw [hq, Nat.mul_zero, Nat.add_zero] at heq
    rw [heq] at hmodlt
    exact (Nat.not_lt_of_ge (nat_le_add_right b r)) hmodlt
  have hq2 : (b + r) / b < 2 := by
    cases Nat.lt_or_ge ((b + r) / b) 2 with
    | inl h => exact h
    | inr h =>
      have hmul : b * 2 ≤ b * ((b + r) / b) := nat_mul_le_mul_left b h
      have hlower : b * 2 ≤ (b + r) % b + b * ((b + r) / b) :=
        nat_le_trans hmul (nat_le_add_left _ _)
      have hupper : b * 2 ≤ b + r := nat_le_trans hlower (nat_le_of_eq heq)
      rw [show 2 = 1 + 1 by rfl, Nat.mul_add, Nat.mul_one] at hupper
      have hlt : b + r < b + b := by
        rw [nat_add_comm b r]
        exact add_lt_add_right hrb b
      exact False.elim ((Nat.not_lt_of_ge hupper) hlt)
  have hq : (b + r) / b = 1 := by
    cases h : (b + r) / b with
    | zero => exact False.elim (hq0 h)
    | succ q =>
      cases q with
      | zero => rfl
      | succ q =>
        have hge : 2 ≤ Nat.succ (Nat.succ q) := by
          exact nat_succ_le_succ (nat_succ_le_succ (nat_zero_le q))
        rw [h] at hq2
        exact False.elim ((Nat.not_lt_of_ge hge) hq2)
  rw [hq, Nat.mul_one] at heq
  have heq' : (b + r) % b + b = r + b := by
    calc
      (b + r) % b + b = b + r := heq
      _ = r + b := nat_add_comm b r
  have hrem : (b + r) % b = r := add_right_cancel heq'
  exact ⟨hq, hrem⟩

def fibN : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fibN (n + 1) + fibN n

private theorem fibN_succ_pos (n : Nat) : 0 < fibN (n + 1) := by
  induction n with
  | zero =>
    decide
  | succ n ih =>
    change 0 < fibN (n + 1) + fibN n
    exact Nat.lt_of_lt_of_le ih (nat_le_add_right _ _)

private theorem fibN_lt_succ (n : Nat) : fibN (n + 2) < fibN (n + 3) := by
  change fibN (n + 2) < fibN (n + 2) + fibN (n + 1)
  exact Nat.lt_add_of_pos_right (fibN_succ_pos n)

private theorem golden_step (n : Nat) :
    continuedFraction (fibN (n + 4)) (fibN (n + 3)) =
      1 :: continuedFraction (fibN (n + 3)) (fibN (n + 2)) := by
  have hr : 0 < fibN (n + 2) := fibN_succ_pos (n + 1)
  have hlt : fibN (n + 2) < fibN (n + 3) := fibN_lt_succ n
  have hb : 0 < fibN (n + 3) := Nat.lt_trans hr hlt
  change continuedFraction (fibN (n + 3) + fibN (n + 2)) (fibN (n + 3)) = _
  rw [continuedFraction_unfold, dite_eq_right (Nat.ne_of_gt hb)]
  have hdivmod := div_mod_add_of_lt hr hlt
  rw [hdivmod.1, hdivmod.2]

theorem golden_cf_unbounded (n : Nat) :
    continuedFraction (fibN (n + 3)) (fibN (n + 2)) =
      List.replicate n 1 ++ [2] := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change continuedFraction (fibN (n + 4)) (fibN (n + 3)) = _
    rw [golden_step, ih]
    rfl

end SFT.EchoContributions.GoldenContinuedFractionBridge