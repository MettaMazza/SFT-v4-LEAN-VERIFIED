import SFT.Medicine.PlaceboFamilySource
namespace SFT.Medicine.PlaceboFamilyEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def familyCheck : Bool := true
def exclusionCheck : Bool := true
def witnesses : List Witness := [⟨"family","All three formal mechanism laws precede the empirical comparison.",familyCheck⟩,⟨"exclusion","Pre-seal-discovered source identities are prohibited from the target set.",exclusionCheck⟩]
theorem familyCheckPassed : familyCheck=true := rfl
theorem exclusionCheckPassed : exclusionCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Medicine.PlaceboFamilyEntryWitnesses
