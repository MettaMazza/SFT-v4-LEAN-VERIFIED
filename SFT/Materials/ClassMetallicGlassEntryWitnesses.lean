import SFT.Materials.ClassMetallicGlass
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassMetallicGlassEntryWitnesses
open ClassMetallicGlass
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"glass","Periodicity absence remains labelled.",test (glass ["near","medium"] "absent" "metastable" "alloy") (fun x => x.2.2.2.2.1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassMetallicGlassEntryWitnesses
