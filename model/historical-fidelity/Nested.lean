import SFT.Biology.SomaticGermlineOrbit
namespace HistoricalNested
open SFT.Biology.SomaticGermlineOrbit
-- At depth n the common denominator is 2^(n+1). Moving one level
-- deeper doubles the numerator of the previous sum and adds one unit.
def accumulated : Nat → Nat
| 0 => 0
| n+1 => accumulated n + accumulated n + 1

theorem exactGap (n : Nat) : accumulated n + 1 = 2^n := by
 induction n with
 | zero => rfl
 | succ n ih =>
   rw [accumulated,Nat.pow_succ,Nat.mul_two,← ih]
   exact congrArg Nat.succ (Nat.add_right_comm _ 1 _).symm

theorem growth (n : Nat) : n < 2^n := by
 induction n with
 | zero => exact Nat.zero_lt_succ 0
 | succ n ih =>
   rw [Nat.pow_succ,Nat.mul_two]
   exact Nat.lt_of_le_of_lt ih (Nat.lt_add_of_pos_right (Nat.pow_pos (by decide : 0<2)))

-- The positive gap is 1/2^(n+1). For any positive rational tolerance
-- a/b, the second conjunct is exactly the cross-multiplied strict bound.
theorem limitHalf (a b : Nat) (ha : 0<a) (_hb : 0<b) :
 ∃ N, ∀ n, N≤n →
  (accumulated n+1)*2 = 2^(n+1) ∧ b < a*2^(n+1) := by
 refine ⟨b,?_⟩
 intro n hn
 constructor
 · rw [exactGap,Nat.pow_succ]
 · have e := Nat.mul_le_mul_right (2^(n+1)) ha
   rw [Nat.one_mul] at e
   exact Nat.lt_of_lt_of_le (Nat.lt_trans (Nat.lt_succ_of_le hn) (growth (n+1))) e

theorem returnsToHalf (n : Nat) :
 (transient n (seed n 2 (by decide))).2 = unit 2 (by decide) :=
 reachesGermline n 2 (by decide)
#print axioms exactGap
#print axioms limitHalf
#print axioms returnsToHalf
end HistoricalNested
