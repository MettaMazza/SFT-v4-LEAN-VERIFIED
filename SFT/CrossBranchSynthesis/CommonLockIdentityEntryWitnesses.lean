import SFT.CrossBranchSynthesis.CommonLockIdentity
namespace SFT.CrossBranchSynthesis.CommonLockIdentityEntryWitnesses
open CommonLockIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"fold","Quarter and three-quarter share half-One image.",foldCheck⟩,⟨"types","Substance identity is explicitly rejected.",typesCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.CommonLockIdentityEntryWitnesses
