import SFT.Materials.DegrWeathering
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrWeatheringEntryWitnesses
open DegrWeathering
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"weathering","change",test (weathering 5 3 2 ["light","water"] ["initial","exposed"]) (fun x => x.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrWeatheringEntryWitnesses
