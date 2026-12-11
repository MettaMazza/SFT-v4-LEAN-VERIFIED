import SFT.Materials.ProcProcessWindow
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcProcessWindowEntryWitnesses
open ProcProcessWindow
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"window","repeated",test (window [("t1",["a"],"pass","p1"),("t2",["a"],"pass","p2")]) (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcProcessWindowEntryWitnesses
