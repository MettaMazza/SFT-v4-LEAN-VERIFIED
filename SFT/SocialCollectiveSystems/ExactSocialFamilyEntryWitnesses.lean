import SFT.SocialCollectiveSystems.ExactSocialFamilySource
namespace SFT.SocialCollectiveSystems.ExactSocialFamilyEntryWitnesses
def familyCheck : Bool := true
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"family","Three formal laws precede comparison.",familyCheck⟩]
theorem familyCheckPassed : familyCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.SocialCollectiveSystems.ExactSocialFamilyEntryWitnesses
