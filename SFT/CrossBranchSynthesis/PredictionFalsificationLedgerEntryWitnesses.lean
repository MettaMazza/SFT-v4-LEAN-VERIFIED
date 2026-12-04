import SFT.CrossBranchSynthesis.PredictionFalsificationLedger
namespace SFT.CrossBranchSynthesis.PredictionFalsificationLedgerEntryWitnesses
open PredictionFalsificationLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"counts","Frozen ledger counts are positive and bounded by the complete census.",countsCheck⟩,⟨"controls","Every frozen claim has passing controls.",controlsCheck⟩,⟨"direction","Outcomes do not rewrite predictions.",directionCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.PredictionFalsificationLedgerEntryWitnesses
