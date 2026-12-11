import SFT.Materials.ElecDefectTrapStates
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecDefectTrapStatesEntryWitnesses
open ElecDefectTrapStates
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"traps","Two unoccupied.",test (traps 5 3 "absence") (fun x => x.2.2.1 == some 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecDefectTrapStatesEntryWitnesses
