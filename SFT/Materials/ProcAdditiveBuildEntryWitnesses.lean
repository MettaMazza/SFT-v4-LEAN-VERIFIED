import SFT.Materials.ProcAdditiveBuild
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcAdditiveBuildEntryWitnesses
open ProcAdditiveBuild
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"additive","layers",test (additive ["l1","l2"] ["p1","p2"] ["b1","b2"] ["start","end"]) (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcAdditiveBuildEntryWitnesses
