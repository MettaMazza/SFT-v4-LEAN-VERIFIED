import SFT.CrossBranchSynthesis.WaveModeIdentity
namespace SFT.CrossBranchSynthesis.WaveModeIdentityEntryWitnesses
open WaveModeIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"count","One longitudinal plus two transverse roles exhaust three-space.",countCheck⟩,⟨"types","Mode substances are not equated.",typesCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.WaveModeIdentityEntryWitnesses
