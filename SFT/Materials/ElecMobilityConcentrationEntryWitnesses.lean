import SFT.Materials.ElecMobilityConcentration
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecMobilityConcentrationEntryWitnesses
open ElecMobilityConcentration
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"separation","Mobility one.",test (mobility 6 2 3) (fun x => x.2.2.2.1 == 1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecMobilityConcentrationEntryWitnesses
