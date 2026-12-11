import SFT.Materials.MicroBoundarySegregation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroBoundarySegregationEntryWitnesses
open MicroBoundarySegregation
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"enrichment","Species x at one-quarter in bulk and three-quarters at boundary is exactly boundary-enriched.",test (segregation ["x","y","y","y"] ["x","x","x","y"]) (fun x => ((x.rows.find? (fun row => row.1 == "x")).map (fun row => row.2.2.2)) == some "boundary-enriched")⟩,⟨"all-species","Every bulk and boundary species remains in the ledger.",test (segregation ["x","y"] ["y","z"]) (·.retained)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroBoundarySegregationEntryWitnesses
