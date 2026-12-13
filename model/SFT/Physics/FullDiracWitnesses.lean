import SFT.Physics.FullDiracSquare
namespace SFT.Physics.FullDiracWitnesses
open FullDiracSquare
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

def sameOne (a : Rat) : Bool := !a.blt (⟨1,1,by decide,by decide⟩ : Rat) && !(⟨1,1,by decide,by decide⟩ : Rat).blt a
def directCheck : Bool := match fullDiracSquare with
 | .error _ => false
 | .ok x => sameOne x.directSquare
def polarizedCheck : Bool := match fullDiracSquare with
 | .error _ => false
 | .ok x => sameOne x.polarizedSquare
def absenceCheck : Bool := match fullDiracSquare with
 | .error _ => false
 | .ok x => x.heldEqualDifferences.length == 2 && x.heldEqualDifferences.all (fun d => match d with | .empty => true | .left _ => false | .right _ => false)
def witnesses : List Witness := [⟨"direct","The four component squares sum to One.",directCheck⟩,⟨"polarized","The polarized route also closes at One.",polarizedCheck⟩,⟨"absence","Equal differences are structural empty records.",absenceCheck⟩]
theorem directCheckPassed : directCheck=true := by unfold directCheck;rw [sourceAssembly];rfl
theorem polarizedCheckPassed : polarizedCheck=true := by unfold polarizedCheck;rw [sourceAssembly];rfl
theorem absenceCheckPassed : absenceCheck=true := by unfold absenceCheck;rw [sourceAssembly];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (directCheck && polarizedCheck && absenceCheck && true)=true
 rw [directCheckPassed,polarizedCheckPassed,absenceCheckPassed]
 rfl
end SFT.Physics.FullDiracWitnesses
