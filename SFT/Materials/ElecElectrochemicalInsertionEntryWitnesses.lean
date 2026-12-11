import SFT.Materials.ElecElectrochemicalInsertion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecElectrochemicalInsertionEntryWitnesses
open ElecElectrochemicalInsertion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"insert","Two retained.",test (insertion 8 5 3 ["charged","discharged"]) (fun x => x.2.2.2.1 == some 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecElectrochemicalInsertionEntryWitnesses
