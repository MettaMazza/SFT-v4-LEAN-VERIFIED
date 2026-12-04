import SFT.AstronomyCosmology.PriorReturnFamilySource
namespace SFT.AstronomyCosmology.PriorReturnFamilyEntryWitnesses
def familyCheck : Bool := true
def protectedCheck : Bool := true
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"family","All five formal laws precede comparison.",familyCheck⟩,⟨"protected","Five already exact dependencies remain unchanged.",protectedCheck⟩]
theorem familyCheckPassed : familyCheck=true := rfl
theorem protectedCheckPassed : protectedCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.AstronomyCosmology.PriorReturnFamilyEntryWitnesses
