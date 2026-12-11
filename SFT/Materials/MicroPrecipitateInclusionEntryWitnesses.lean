import SFT.Materials.MicroPrecipitateInclusion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroPrecipitateInclusionEntryWitnesses
open MicroPrecipitateInclusion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"coherent","Equal recurrences force a coherent boundary.",test (inclusion 3 3 6) (fun x => x.classification == "coherent")⟩,⟨"bounded-classes","A common return within span is semicoherent; beyond span is explicitly incoherent at that scope.",test (inclusion 2 3 6) (fun x => x.classification.startsWith "semicoherent") && test (inclusion 2 3 5) (fun x => x.classification.startsWith "incoherent")⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroPrecipitateInclusionEntryWitnesses
