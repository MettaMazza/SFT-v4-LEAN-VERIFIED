import SFT.Materials.BioBioresorptionDegradation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.BioBioresorptionDegradationEntryWitnesses
open BioBioresorptionDegradation
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.BioLedgerLaws
def witnesses : List Witness := [⟨"resorption","partition",test (resorption 5 3 2 ["product"] ["start","end"]) (fun x => x.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.BioBioresorptionDegradationEntryWitnesses
