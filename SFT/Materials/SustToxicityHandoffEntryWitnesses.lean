import SFT.Materials.SustToxicityHandoff
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustToxicityHandoffEntryWitnesses
open SustToxicityHandoff
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"toxicity","handoff",test (handoff "m" ["e"] ["o"] "materials" "medicine") (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustToxicityHandoffEntryWitnesses
