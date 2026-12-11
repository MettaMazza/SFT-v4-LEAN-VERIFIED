import SFT.Materials.ProcJoining
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcJoiningEntryWitnesses
open ProcJoining
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"joining","interface",test (joining ["a","b"] 5 4 1 "weld" ["start","joined"]) (fun x => x.2.2.2.2.2.2.1 == 4/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcJoiningEntryWitnesses
