import SFT.Materials.SustCircularFlow
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustCircularFlowEntryWitnesses
open SustCircularFlow
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"flow","custody",test (circular ["a","b"] [("a","b",1,"m")] "boundary") (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustCircularFlowEntryWitnesses
