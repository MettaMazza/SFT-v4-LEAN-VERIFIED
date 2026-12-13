import SFT.Chemistry.SmithiumSpectroscopicClasses
namespace SFT.Chemistry.SmithiumSpectroscopyEntryWitnesses
open SmithiumSpectroscopicClasses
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

def capacityCheck : Bool := match spectroscopicClassRecord with
 | .error _ => false
 | .ok r => r.capacity == 18
def holesCheck : Bool := match spectroscopicClassRecord with
 | .error _ => false
 | .ok r => r.holes == 12
def classesCheck : Bool := match spectroscopicClassRecord with
 | .error _ => false
 | .ok r => r.electricDipoleAdjacentClasses == ["g-to-f","g-to-h","f-to-g","h-to-g"]
def witnesses : List Witness := [⟨"capacity","The 5g carrier has capacity 18.",capacityCheck⟩,⟨"holes","Six occupied carriers leave twelve holes.",holesCheck⟩,⟨"classes","Both E1-adjacent directions are retained.",classesCheck⟩]
theorem capacityCheckPassed : capacityCheck = true := rfl
theorem holesCheckPassed : holesCheck = true := rfl
theorem classesCheckPassed : classesCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumSpectroscopyEntryWitnesses
