import SFT.Materials.SoftMembrane
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftMembraneEntryWitnesses
open SoftMembrane
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"membrane","transport",test (membrane 5 3 2 ["active","support"] "boundary") (fun x => x.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftMembraneEntryWitnesses
