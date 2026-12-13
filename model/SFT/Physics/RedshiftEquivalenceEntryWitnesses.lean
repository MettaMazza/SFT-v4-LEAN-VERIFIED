import SFT.Physics.RedshiftEquivalence
namespace SFT.Physics.RedshiftEquivalenceEntryWitnesses
open RedshiftEquivalence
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

def same (a b : Rat) : Bool := !a.blt b && !b.blt a
def equivalenceCheck : Bool := match redshiftEquivalence (.fraction ⟨1,4,by decide,by decide⟩) (.fraction ⟨1,1,by decide,by decide⟩) with
 | .error _ => false
 | .ok x => same x.gravitationalRedshift ⟨1,4,by decide,by decide⟩ && same x.acceleratedDoppler ⟨1,4,by decide,by decide⟩
def witnesses : List Witness := [⟨"equivalence","The two weak-field shifts are identical quarter-One carriers.",equivalenceCheck⟩]
theorem equivalenceCheckPassed : equivalenceCheck=true := by unfold equivalenceCheck;rw [originalRecord];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (equivalenceCheck && true)=true
 rw [equivalenceCheckPassed]
 rfl
end SFT.Physics.RedshiftEquivalenceEntryWitnesses
