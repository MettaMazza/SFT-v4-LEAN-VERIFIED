import SFT.Materials.DegrPassivation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrPassivationEntryWitnesses
open DegrPassivation
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"passivation","boundary",test (passivation 5 4 1 "oxide" "held") (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrPassivationEntryWitnesses
