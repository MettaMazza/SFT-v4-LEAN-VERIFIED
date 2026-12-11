import SFT.Materials.BioMechanicalMatching
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.BioMechanicalMatchingEntryWitnesses
open BioMechanicalMatching
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.BioLedgerLaws
def witnesses : List Witness := [⟨"matching","load",test (matching 8 3 4 1 "layered") (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.BioMechanicalMatchingEntryWitnesses
