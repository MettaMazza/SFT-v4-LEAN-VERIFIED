import SFT.Physics.GravitonPolarization
namespace SFT.Physics.GravitonPolarizationEntryWitnesses
open GravitonPolarization
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def fourCheck : Bool := match gravitonPolarizations (.integer 4) with
 | .error _ => false
 | .ok x => match x.physicalPolarizations with
   | none => false
   | some n => n==2
def planarCheck : Bool := match gravitonPolarizations (.integer 3) with
 | .error _ => false
 | .ok x => x.physicalPolarizations.isNone
def witnesses : List Witness := [⟨"four","Four-dimensional support leaves two polarizations.",fourCheck⟩,⟨"planar","Planar support has an empty propagating polarization record.",planarCheck⟩]
theorem fourCheckPassed : fourCheck=true := by unfold fourCheck;rw [originalFour];rfl
theorem planarCheckPassed : planarCheck=true := by unfold planarCheck;rw [originalPlanar];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (fourCheck && planarCheck && true)=true
 rw [fourCheckPassed,planarCheckPassed]
 rfl
end SFT.Physics.GravitonPolarizationEntryWitnesses
