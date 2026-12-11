import SFT.Materials.SustSubstitution
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustSubstitutionEntryWitnesses
open SustSubstitution
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"substitution","function",test (substitution "a" "b" ["f1","f2"] ["f1","f2"] ["f2","f1"] "same") (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustSubstitutionEntryWitnesses
