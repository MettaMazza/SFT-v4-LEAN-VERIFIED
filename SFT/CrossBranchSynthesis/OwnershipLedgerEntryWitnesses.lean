import SFT.CrossBranchSynthesis.OwnershipLedger
namespace SFT.CrossBranchSynthesis.OwnershipLedgerEntryWitnesses
open OwnershipLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"owner","Every claim has one branch owner.",ownerCheck⟩,⟨"returns","All thirteen prerequisite return families are complete.",returnsCheck⟩,⟨"root","Every frozen claim is root traced.",rootCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.OwnershipLedgerEntryWitnesses
