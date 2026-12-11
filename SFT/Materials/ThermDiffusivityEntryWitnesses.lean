import SFT.Materials.ThermDiffusivity
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ThermDiffusivityEntryWitnesses
open ThermDiffusivity
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"diffusivity","Conductivity twelve over density two and heat capacity three is exact diffusivity two.",test (diffusivity 12 2 3) (fun x => x.2.2.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermDiffusivityEntryWitnesses
