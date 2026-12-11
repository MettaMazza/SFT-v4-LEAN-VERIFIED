import SFT.Materials.DegrHydrogenUptake
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrHydrogenUptakeEntryWitnesses
open DegrHydrogenUptake
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"hydrogen","uptake",test (uptake 5 3 2 1 2 ["surface","bulk"]) (fun x => x.2.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrHydrogenUptakeEntryWitnesses
