import SFT.Physics.HorizonInformation
namespace SFT.Physics.HorizonInformationEntryWitnesses
open HorizonInformation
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

def localCheck : Bool := match horizonInformationLedger with
 | .error _ => false
 | .ok x => x.locallyClosedPredecessor.isEmpty
def boundaryCheck : Bool := match horizonInformationLedger with
 | .error _ => false
 | .ok x => x.retainedBoundaryRecords.length==8
def inverseCheck : Bool := match horizonInformationLedger with
 | .error _ => false
 | .ok x => x.reconstructibleWithCompleteInverseRecord
def witnesses : List Witness := [⟨"local","Local predecessor is structurally closed.",localCheck⟩,⟨"boundary","Eight exact boundary records remain.",boundaryCheck⟩,⟨"inverse","Complete inverse records permit reconstruction.",inverseCheck⟩]
theorem localCheckPassed : localCheck=true := by unfold localCheck;rw [completeSourceRecord] <;> rfl
theorem boundaryCheckPassed : boundaryCheck=true := by unfold boundaryCheck;rw [completeSourceRecord] <;> rfl
theorem inverseCheckPassed : inverseCheck=true := by unfold inverseCheck;rw [completeSourceRecord] <;> rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (localCheck && boundaryCheck && inverseCheck && true)=true
 rw [localCheckPassed,boundaryCheckPassed,inverseCheckPassed]
 rfl
end SFT.Physics.HorizonInformationEntryWitnesses
