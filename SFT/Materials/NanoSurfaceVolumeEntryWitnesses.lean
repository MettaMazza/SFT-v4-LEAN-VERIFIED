import SFT.Materials.NanoSurfaceVolume
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoSurfaceVolumeEntryWitnesses
open NanoSurfaceVolume
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"surface","successor dominance",test (surface 3) (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoSurfaceVolumeEntryWitnesses
