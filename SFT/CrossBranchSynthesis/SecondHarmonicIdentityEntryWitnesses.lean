import SFT.CrossBranchSynthesis.SecondHarmonicIdentity
namespace SFT.CrossBranchSynthesis.SecondHarmonicIdentityEntryWitnesses
open SecondHarmonicIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"doubling","Every registered pre-completion row doubles exactly.",doublingCheck⟩,⟨"count","The harmonic copy count is two.",countCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.SecondHarmonicIdentityEntryWitnesses
