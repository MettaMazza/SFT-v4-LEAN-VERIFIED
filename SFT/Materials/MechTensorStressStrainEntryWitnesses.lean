import SFT.Materials.MechTensorStressStrain
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechTensorStressStrainEntryWitnesses
open MechTensorStressStrain
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"tensor","Two axes remain distinct.",test (oriented [("x",4,2,"forward"),("y",3,1,"opposed")]) (fun x => x.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechTensorStressStrainEntryWitnesses
