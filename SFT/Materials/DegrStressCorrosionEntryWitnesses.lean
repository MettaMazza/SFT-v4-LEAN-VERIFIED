import SFT.Materials.DegrStressCorrosion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrStressCorrosionEntryWitnesses
open DegrStressCorrosion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"stress-corrosion","crack",test (stress 5 3 2 4 "chloride" ["start","front"]) (fun x => x.2.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrStressCorrosionEntryWitnesses
