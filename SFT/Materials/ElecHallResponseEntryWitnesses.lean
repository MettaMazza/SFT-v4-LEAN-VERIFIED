import SFT.Materials.ElecHallResponse
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecHallResponseEntryWitnesses
open ElecHallResponse
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"hall","Hall part one.",test (hall 6 2 2 2 3 "electron") (fun x => x.1 == 1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecHallResponseEntryWitnesses
