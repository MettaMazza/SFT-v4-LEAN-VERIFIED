import SFT.Materials.DegrWear
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrWearEntryWitnesses
open DegrWear
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"wear","modes",test (wear 1 2 3 4 "surface" ["start","end"]) (fun x => x.2.2.2.2.2.2.1.sum == 1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrWearEntryWitnesses
