import SFT.Materials.MechTransverseStrain
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechTransverseStrainEntryWitnesses
open MechTransverseStrain
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"part","One transverse per four longitudinal is one-quarter.",test (transverse 4 1 "contracted") (fun x => x.2.2.2 == 1/4)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechTransverseStrainEntryWitnesses
