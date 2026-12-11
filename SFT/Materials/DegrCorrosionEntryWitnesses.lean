import SFT.Materials.DegrCorrosion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrCorrosionEntryWitnesses
open DegrCorrosion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"corrosion","path",test (corrosion 5 3 2 ["anode","transfer","cathode"] "aqueous") (fun x => x.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrCorrosionEntryWitnesses
