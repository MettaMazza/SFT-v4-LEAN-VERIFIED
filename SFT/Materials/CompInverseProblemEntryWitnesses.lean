import SFT.Materials.CompInverseProblem
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompInverseProblemEntryWitnesses
open CompInverseProblem
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"inverse","unique",test (inverseProblem ["a","b"] [("a","x"),("b","y")] "y") (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompInverseProblemEntryWitnesses
