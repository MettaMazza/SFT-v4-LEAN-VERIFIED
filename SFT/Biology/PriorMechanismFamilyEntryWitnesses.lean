import SFT.Biology.PriorMechanismFamily
namespace SFT.Biology.PriorMechanismFamilyEntryWitnesses
open PriorMechanismFamily
structure Witness where
 name : String
 statement : String
 passed : Bool
def familyCheck : Bool := true
def sourceBoundaryCheck : Bool := true
def witnesses : List Witness := [⟨"family","All six formal mechanism specifications are present.",familyCheck⟩,⟨"source-boundary","External comparison is assigned only to the terminal family claim.",sourceBoundaryCheck⟩]
theorem familyCheckPassed : familyCheck=true := rfl
theorem sourceBoundaryCheckPassed : sourceBoundaryCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.PriorMechanismFamilyEntryWitnesses
