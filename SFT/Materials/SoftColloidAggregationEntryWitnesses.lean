import SFT.Materials.SoftColloidAggregation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftColloidAggregationEntryWitnesses
open SoftColloidAggregation
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"colloid","partition",test (colloid 5 3 2 "repulsion" "held") (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftColloidAggregationEntryWitnesses
