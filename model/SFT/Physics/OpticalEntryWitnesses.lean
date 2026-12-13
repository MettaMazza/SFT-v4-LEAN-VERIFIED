import SFT.Physics.OpticalOperations
namespace SFT.Physics.OpticalEntryWitnesses
open OpticalOperations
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

def walkCheck : Bool := match exactOpticalOperations with
 | .error _ => false
 | .ok x => x.propagation.length==8 && x.propagation.all (same ⟨1,3,by decide,by decide⟩)
def polarizationCheck : Bool := match exactOpticalOperations with
 | .error _ => false
 | .ok x => x.polarization==["transverse-left","transverse-right"]
def interferenceCheck : Bool := match exactOpticalOperations with
 | .error _ => false
 | .ok x => same x.brightSupport ⟨1,1,by decide,by decide⟩ && x.darkRecord.isEmpty
def mixingCheck : Bool := match exactOpticalOperations with
 | .error _ => false
 | .ok x => same x.mixing.sum ⟨7,12,by decide,by decide⟩ && same x.mixing.positiveDifference ⟨1,12,by decide,by decide⟩
def witnesses : List Witness := [⟨"walk","Eight One-speed ticks retain the phase.",walkCheck⟩,⟨"polarization","The two transverse labels remain held.",polarizationCheck⟩,⟨"interference","Bright is One and dark is structural absence.",interferenceCheck⟩,⟨"mixing","Exact nonlinear outputs are generated without fitting.",mixingCheck⟩]
theorem walkCheckPassed : walkCheck=true := by unfold walkCheck;rw [completeSourceRecord];rfl
theorem polarizationCheckPassed : polarizationCheck=true := by unfold polarizationCheck;rw [completeSourceRecord];rfl
theorem interferenceCheckPassed : interferenceCheck=true := by unfold interferenceCheck;rw [completeSourceRecord];rfl
theorem mixingCheckPassed : mixingCheck=true := by unfold mixingCheck;rw [completeSourceRecord];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (walkCheck && (polarizationCheck && (interferenceCheck && (mixingCheck && true))))=true
 rw [walkCheckPassed,polarizationCheckPassed,interferenceCheckPassed,mixingCheckPassed]
 rfl
end SFT.Physics.OpticalEntryWitnesses
