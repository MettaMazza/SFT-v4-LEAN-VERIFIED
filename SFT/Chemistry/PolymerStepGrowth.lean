import SFT.Chemistry.PolymerGrowthPaths
import SFT.Foundation.FractionReduction
namespace SFT.Chemistry.PolymerStepGrowth
abbrev Count := PolymerGrowthNetwork.Count
-- None is the source EmptyOne bond count, not an additional numerical input.
def bondCount : Option Count → Nat
 | none=>0
 | some n=>n.value
def chainCount (initial : Count) (bonds : Option Count) : Except String Count :=
 if h : bondCount bonds < initial.value then
 .ok ⟨initial.value-bondCount bonds,SFT.Foundation.ExactCast.subtractPositive initial.value (bondCount bonds) h⟩
 else .error "finite step-growth support cannot consume every component"
theorem acceptedCount (initial : Count) (bonds : Option Count) (h : bondCount bonds < initial.value) :
 chainCount initial bonds = .ok ⟨initial.value-bondCount bonds,SFT.Foundation.ExactCast.subtractPositive initial.value (bondCount bonds) h⟩ := by
 unfold chainCount
 rw [dite_eq_left h]
theorem exhaustedRejected (initial : Count) (bonds : Option Count) (h : ¬bondCount bonds < initial.value) :
 chainCount initial bonds = .error "finite step-growth support cannot consume every component" := by
 unfold chainCount
 rw [dite_eq_right h]
theorem exactComponentAccount (initial : Count) (bonds : Option Count) (h : bondCount bonds < initial.value) :
 (initial.value-bondCount bonds)+bondCount bonds=initial.value :=
 SFT.Foundation.FractionReduction.subtractAdd _ _ (Nat.le_of_lt h)
theorem oneMoreMerge (initial bonds : Nat) (h : bonds+1<initial) :
 (initial-(bonds+1))+1=initial-bonds := by
 induction bonds generalizing initial with
 | zero=>
   cases initial with
   | zero=>exact False.elim (Nat.not_lt_zero _ h)
   | succ n=>rfl
 | succ bonds ih=>
   cases initial with
   | zero=>exact False.elim (Nat.not_lt_zero _ h)
   | succ n=>
     rw [Nat.succ_sub_succ_eq_sub,Nat.succ_sub_succ_eq_sub]
     exact ih n (Nat.lt_of_succ_lt_succ h)
theorem noBondRetainsInitial (initial : Count) : chainCount initial none = .ok initial := by
 rw [acceptedCount initial none initial.positive]
 rfl
theorem originalWitness : (5:Nat)-3=2 ∧ (5:Nat)-4=1 ∧ (2:Nat)+3=5 ∧ (6:Nat)=2*3 :=
 ⟨rfl,rfl,rfl,rfl⟩
end SFT.Chemistry.PolymerStepGrowth
