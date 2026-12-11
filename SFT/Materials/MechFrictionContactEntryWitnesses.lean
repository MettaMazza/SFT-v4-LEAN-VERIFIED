import SFT.Materials.MechFrictionContact
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechFrictionContactEntryWitnesses
open MechFrictionContact
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"friction","Tangential two over normal eight is one-quarter.",test (friction 2 8 3) (fun x => x.2.2.2 == 1/4)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechFrictionContactEntryWitnesses
