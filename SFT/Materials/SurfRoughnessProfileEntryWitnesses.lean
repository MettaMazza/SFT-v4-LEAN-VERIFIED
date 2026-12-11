import SFT.Materials.SurfRoughnessProfile
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SurfRoughnessProfileEntryWitnesses
open SurfRoughnessProfile
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SurfLedgerLaws
def witnesses : List Witness := [⟨"roughness","range",test (roughness [1,3,2] 5 "profilometry") (fun x => x.2.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SurfRoughnessProfileEntryWitnesses
