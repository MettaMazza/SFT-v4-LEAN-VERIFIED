import SFT.Materials.CompErrorLedger
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompErrorLedgerEntryWitnesses
open CompErrorLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"error","sum",test (errors [1/3,2/3] 1 "held") (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompErrorLedgerEntryWitnesses
