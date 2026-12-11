import SFT.Materials.ClassSolidSolutionAlloy
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassSolidSolutionAlloyEntryWitnesses
open ClassSolidSolutionAlloy
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"alloy","Exact two-phase partition.",test (alloy ["A","B"] [3,2] ["solution","compound"]) (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassSolidSolutionAlloyEntryWitnesses
