import SFT.Materials.OptExcitonDynamics
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptExcitonDynamicsEntryWitnesses
open OptExcitonDynamics
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"exciton","Exact retained part two fifths.",test (exciton 5 3 2 4 ["generated","transported","terminal"]) (fun x => x.2.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptExcitonDynamicsEntryWitnesses
