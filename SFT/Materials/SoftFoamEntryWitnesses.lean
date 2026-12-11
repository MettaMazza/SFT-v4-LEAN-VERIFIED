import SFT.Materials.SoftFoam
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftFoamEntryWitnesses
open SoftFoam
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"foam","drainage",test (foam 5 3 2 4 "air") (fun x => x.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftFoamEntryWitnesses
