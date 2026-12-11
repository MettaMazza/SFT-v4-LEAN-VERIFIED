import SFT.Materials.MechViscoplasticFlow
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechViscoplasticFlowEntryWitnesses
open MechViscoplasticFlow
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"permanent","Five applied and two recovered retain three.",test (permanent 5 2) (fun x => x.2.2.1 == some 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechViscoplasticFlowEntryWitnesses
