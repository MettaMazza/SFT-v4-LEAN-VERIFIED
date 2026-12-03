import SFT.Chemistry.SmithiumSpectroscopicClasses
namespace SFT.Chemistry.SmithiumSpectroscopyEntryWitnesses
open SmithiumSpectroscopicClasses
structure Witness where
 name : String
 statement : String
 passed : Bool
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
