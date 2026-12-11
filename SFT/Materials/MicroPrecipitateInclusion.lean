import SFT.Materials.MicrostructureLaws
namespace SFT.Materials.MicroPrecipitateInclusion
open MicrostructureLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.MicroPrecipitateInclusion

namespace SFT.Materials.MicroPrecipitateInclusion
open MicrostructureLaws

theorem firstReturn (a b n c : Nat) (last : (c+n*a)%b = 0) :
    ∃ i ≤ n, seek a b n c = c+i*a ∧ (c+i*a)%b = 0 ∧
      ∀ j < i, (c+j*a)%b ≠ 0 := by
  induction n generalizing c with
  | zero =>
    exact ⟨0, Nat.le_refl _, by simp [seek], last, by intro j h; omega⟩
  | succ n ih =>
    by_cases h : c%b = 0
    · exact ⟨0, Nat.zero_le _, by simp [seek,h], by simpa using h, by intro j hj; omega⟩
    · have shift (k : Nat) : c+k.succ*a = c+a+k*a := by
        rw [Nat.succ_mul]
        omega
      rw [shift] at last
      obtain ⟨i,hi,eq,hit,earlier⟩ := ih (c+a) last
      refine ⟨i.succ, Nat.succ_le_succ hi, ?_, ?_, ?_⟩
      · rw [shift,seek,if_neg (by simpa using h : ¬(c%b == 0) = true)]
        exact eq
      · rwa [shift]
      · intro j hj
        cases j with
        | zero => simpa using h
        | succ k =>
          rw [shift]
          exact earlier k (Nat.lt_of_succ_lt_succ hj)

theorem positiveCommonReturn (a b : Nat) (hb : 0 < b) :
    ∃ i ≤ b-1, seek a b (b-1) a = a+i*a ∧ (a+i*a)%b = 0 ∧
      ∀ j < i, (a+j*a)%b ≠ 0 := by
  apply firstReturn
  have h : a+(b-1)*a = b*a := by
    have e := Nat.succ_mul (b-1) a
    rw [show (b-1).succ = b by omega] at e
    omega
  rw [h,Nat.mul_comm]
  simp
end SFT.Materials.MicroPrecipitateInclusion
