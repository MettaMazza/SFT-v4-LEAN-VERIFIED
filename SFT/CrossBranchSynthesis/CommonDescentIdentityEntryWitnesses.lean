import SFT.CrossBranchSynthesis.CommonDescentIdentity
namespace SFT.CrossBranchSynthesis.CommonDescentIdentityEntryWitnesses
open CommonDescentIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"order","The independent finite trace is strictly descending.",orderCheck⟩,⟨"types","Domain dynamics are not equated.",typesCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.CommonDescentIdentityEntryWitnesses
