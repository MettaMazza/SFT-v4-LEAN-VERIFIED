import SFT.Materials.MechWorkHardening
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechWorkHardeningEntryWitnesses
open MechWorkHardening
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"hardening","Later yield five exceeds first three by two.",test (hardening 3 5 ["worked"]) (fun x => x.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechWorkHardeningEntryWitnesses
