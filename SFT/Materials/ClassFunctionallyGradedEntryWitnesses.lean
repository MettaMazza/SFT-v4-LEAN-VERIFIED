import SFT.Materials.ClassFunctionallyGraded
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassFunctionallyGradedEntryWitnesses
open ClassFunctionallyGraded
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"graded","Ordered gradient retained.",test (graded ["left","middle","right"] [2,3,5]) (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassFunctionallyGradedEntryWitnesses
