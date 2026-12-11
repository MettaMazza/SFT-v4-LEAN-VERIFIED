import SFT.Materials.OptLightScattering
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptLightScatteringEntryWitnesses
open OptLightScattering
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"scatter","Exact scattered half.",test (scatter 8 2 2 4 "bidirectional") (fun x => x.2.2.2.2.2.1 == 1/2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptLightScatteringEntryWitnesses
