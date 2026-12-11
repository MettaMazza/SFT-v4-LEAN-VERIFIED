import SFT.Materials.CompPhaseField
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompPhaseFieldEntryWitnesses
open CompPhaseField
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"phasefield","correspondence",test (phaseField 3 ["a","b","a"] [["a","b"]] "held") (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompPhaseFieldEntryWitnesses
