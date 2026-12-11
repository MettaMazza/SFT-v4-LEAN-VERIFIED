import SFT.Materials.DegrServiceLife
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrServiceLifeEntryWitnesses
open DegrServiceLife
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"service","boundary",test (service 3 1 2 [1,2,3] "held" "right-censored") (fun x => x.2.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrServiceLifeEntryWitnesses
