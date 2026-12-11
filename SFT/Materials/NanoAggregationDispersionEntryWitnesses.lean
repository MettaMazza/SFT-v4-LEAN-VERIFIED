import SFT.Materials.NanoAggregationDispersion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoAggregationDispersionEntryWitnesses
open NanoAggregationDispersion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"dispersion","complete custody",test (aggregation ["p1","p2","p3"] [["p1","p2"],["p3"]] "water" ["prepared","measured"]) (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoAggregationDispersionEntryWitnesses
