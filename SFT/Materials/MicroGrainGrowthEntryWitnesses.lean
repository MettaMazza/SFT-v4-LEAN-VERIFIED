import SFT.Materials.MicroGrainGrowth
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroGrainGrowthEntryWitnesses
open MicroGrainGrowth
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"curvature-transfer","The higher boundary/area part donates one cell to the lower part.",test (growth [(4,4),(8,4)]) (fun x => x.finalAreas == [3,9])⟩,⟨"conservation","The cell transfer preserves the complete material carrier.",test (growth [(4,4),(8,4)]) (·.conserved)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroGrainGrowthEntryWitnesses
