import SFT.Materials.ProcForming
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcFormingEntryWitnesses
open ProcForming
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"forming","texture",test (forming 3 ["a","a","b"] ["a","b","b"] ["load1","load2"] ["hot","cool"]) (fun x => x.2.2.2.2.2.1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcFormingEntryWitnesses
