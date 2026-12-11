import SFT.Materials.SustRecoveryYield
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustRecoveryYieldEntryWitnesses
open SustRecoveryYield
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"recovery","closes",test (recovery 3 2 1 "method" "scope") (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustRecoveryYieldEntryWitnesses
