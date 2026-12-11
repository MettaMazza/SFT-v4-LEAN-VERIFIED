import SFT.Materials.CompLearningBoundary
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompLearningBoundaryEntryWitnesses
open CompLearningBoundary
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"learning","all rows",test (learning ["train"] ["a","b"] ["a","a"] "held") (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompLearningBoundaryEntryWitnesses
