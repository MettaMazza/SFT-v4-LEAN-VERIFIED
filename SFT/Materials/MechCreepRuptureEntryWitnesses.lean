import SFT.Materials.MechCreepRupture
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechCreepRuptureEntryWitnesses
open MechCreepRupture
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"creep","Rupture five follows the complete time path.",test (creep [(1,1),(3,2)] 5) (fun x => x.2.1 == 5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechCreepRuptureEntryWitnesses
