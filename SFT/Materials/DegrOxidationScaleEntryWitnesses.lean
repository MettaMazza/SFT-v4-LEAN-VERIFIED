import SFT.Materials.DegrOxidationScale
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrOxidationScaleEntryWitnesses
open DegrOxidationScale
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"oxidation","partition",test (oxidation 5 3 2 1 ["start","scale"]) (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrOxidationScaleEntryWitnesses
