import SFT.Materials.MechFractureEnergy
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechFractureEnergyEntryWitnesses
open MechFractureEnergy
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"fracture","Six work units per three surface units is two.",test (fracture 6 3) (fun x => x.2.2 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechFractureEnergyEntryWitnesses
