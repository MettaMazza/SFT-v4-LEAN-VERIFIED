import SFT.Materials.ProcMachining
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcMachiningEntryWitnesses
open ProcMachining
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"machining","damage",test (machining 5 3 2 "grind" "tool" ["start","end"]) (fun x => x.2.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcMachiningEntryWitnesses
