import SFT.Materials.ThermPhaseStorage
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ThermPhaseStorageEntryWitnesses
open ThermPhaseStorage
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"phase-storage","Sensible two, latent five and sensible three close stored carrier ten.",test (storage 2 5 3 ["solid","transition","liquid"]) (fun x => x.2.2.2.2.1 == 10)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermPhaseStorageEntryWitnesses
