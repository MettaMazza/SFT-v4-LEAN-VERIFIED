import SFT.Materials.MicroDefectPopulation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroDefectPopulationEntryWitnesses
open MicroDefectPopulation
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"site-parts","Two defects among eight sites force exact defect and host parts one-quarter and three-quarters.",test (siteBalance 8 [2,7]) (fun x => x.defectPart == some (1/4) && x.hostPart == some (3/4))⟩,⟨"balance","Defect and host classes recompose all eight sites.",test (siteBalance 8 [2,7]) (·.complete)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroDefectPopulationEntryWitnesses
