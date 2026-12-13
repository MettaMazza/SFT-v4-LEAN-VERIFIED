import SFT.Materials.MicrostructureLaws
import SFT.Foundation.FractionReduction
namespace SFT.Materials.MicroPrecipitateInclusion
open MicrostructureLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false

theorem firstReturn (a b n c : Nat) (last : (c+n*a)%b = 0) :
    ∃ i ≤ n, seek a b n c = c+i*a ∧ (c+i*a)%b = 0 ∧
      ∀ j < i, (c+j*a)%b ≠ 0 := by
 have start (d : Nat) : d+0*a = d := congrArg (d+·) (Nat.zero_mul a)
 induction n generalizing c with
 | zero => exact ⟨0,Nat.le_refl _,(start c).symm,last,fun j hj => (Nat.not_lt_zero j hj).elim⟩
 | succ n ih =>
   if h : c%b = 0 then
     have htest : (c%b == 0) = true := by rw [h]; rfl
     refine ⟨0,Nat.zero_le _,?_,?_,fun j hj => (Nat.not_lt_zero j hj).elim⟩
     · rw [seek,ite_eq_left htest,start]
     · rw [start]; exact h
   else
     have shift (k : Nat) : c+k.succ*a = c+a+k*a := by
       rw [Nat.succ_mul,Nat.add_comm (k*a) a,Nat.add_assoc]
     rw [shift] at last
     obtain ⟨i,hi,eq,hit,earlier⟩ := ih (c+a) last
     have hn : ¬ (c%b == 0) = true := fun he => h (Nat.eq_of_beq_eq_true he)
     refine ⟨i.succ,Nat.succ_le_succ hi,?_,?_,?_⟩
     · rw [seek,ite_eq_right hn,shift]; exact eq
     · rw [shift]; exact hit
     · intro j hj
       cases j with
       | zero => rw [start]; exact h
       | succ k => rw [shift]; exact earlier k (Nat.lt_of_succ_lt_succ hj)

theorem positiveCommonReturn (a b : Nat) (hb : 0 < b) :
    ∃ i ≤ b-1, seek a b (b-1) a = a+i*a ∧ (a+i*a)%b = 0 ∧
      ∀ j < i, (a+j*a)%b ≠ 0 := by
  apply firstReturn
  have h : a+(b-1)*a = b*a := by
    cases b with
    | zero => exact False.elim (Nat.not_lt_zero _ hb)
    | succ n => exact (Nat.add_comm _ _).trans (Nat.succ_mul n a).symm
  rw [h]
  have q := SFT.Foundation.FractionReduction.remainderQuotient (b*a) b hb
  rw [SFT.Foundation.FractionReduction.divisionMultiple b a hb] at q
  have e := congrArg (fun k => k - b*a) q
  rw [SFT.Foundation.ExactCast.addSubtract] at e
  exact e.trans (Nat.sub_self _)
end SFT.Materials.MicroPrecipitateInclusion
