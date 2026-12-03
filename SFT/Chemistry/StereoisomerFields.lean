import SFT.Chemistry.StereoisomerEnumeration
namespace SFT.Chemistry.StereoisomerFields
open MolecularGraphCarrier StereoisomerEnumeration
-- Source ExactAtom reconstruction changes only its assigned orientation.
theorem atomReconstruction (old out : Atom) (orientation : String)
 (accepted : constructAtom old.element old.isotope old.chargeHand old.chargeMagnitude orientation=.ok out) :
 out.element=old.element ∧ out.isotope=old.isotope ∧ out.chargeHand=old.chargeHand ∧
 out.chargeMagnitude=old.chargeMagnitude ∧ out.orientation=orientation := by
 unfold constructAtom at accepted
 cases h₁ : !elementAdmitted old.element <;>
  cases h₂ : !(["neutral","gain","loss"].any (SFT.Host.Text.equal old.chargeHand)) <;>
  cases h₃ : (SFT.Host.Text.equal old.chargeHand "neutral" && !isStructuralAbsence old.chargeMagnitude) <;>
  cases h₄ : (!SFT.Host.Text.equal old.chargeHand "neutral" && !isCount old.chargeMagnitude) <;>
  cases h₅ : !fibreAdmitted orientation
 all_goals
  try rw [h₁] at accepted
  try rw [h₂] at accepted
  try rw [h₃] at accepted
  try rw [h₄] at accepted
  try rw [h₅] at accepted
  dsimp only [Bool.false_eq_true,ite_false,ite_true,Bind.bind,Except.bind] at accepted
  first
  | have same : Atom.mk old.element old.isotope old.chargeHand old.chargeMagnitude orientation=out := Except.ok.inj accepted
    cases same
    exact ⟨rfl,rfl,rfl,rfl,rfl⟩
  | cases accepted

theorem candidateRetainsBonds (graph candidate : Graph) (centres : List SFT.Physics.CapabilityValues.PositiveCount)
 (hands : List String) (accepted : stereoCandidate graph centres hands=.ok candidate) : candidate.bonds=graph.bonds := by
 unfold stereoCandidate at accepted
 dsimp only at accepted
 cases atoms : graph.atoms.zipIdx.mapM (fun (atom,index)=>
  constructAtom atom.element atom.isotope atom.chargeHand atom.chargeMagnitude
   (assignedOrientation ((centrePositions centres).zip hands) (index+1) atom.orientation)) with
 | error error=>rw [atoms] at accepted; cases accepted
 | ok rebuilt=>
  rw [atoms] at accepted
  exact (graphRetainsCarrier rebuilt graph.bonds candidate accepted).2
private theorem appendLength (xs ys : List α) : (xs++ys).length=xs.length+ys.length := by
 induction xs with
 | nil=>change ys.length=0+ys.length; rw [Nat.zero_add]
 | cons x xs ih=>change (xs++ys).length+1=(xs.length+1)+ys.length
                 rw [ih,Nat.succ_add]
theorem fibreWordCount (n : Nat) : (handWords n).length=2^n := by
 induction n with
 | zero=>rfl
 | succ n ih=>
  rw [handWords,appendLength,SFT.Foundation.CommonRefinement.mapLength,SFT.Foundation.CommonRefinement.mapLength,ih,Nat.pow_succ]
  rw [Nat.mul_succ,Nat.mul_succ,Nat.mul_zero,Nat.zero_add]
end SFT.Chemistry.StereoisomerFields
