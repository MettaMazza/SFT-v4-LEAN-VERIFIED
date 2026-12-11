import SFT.Materials.SoftJamming
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftJammingEntryWitnesses
open SoftJamming
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"jamming","boundary",test (jam "flow" "jammed" 5 4 ["flow","jammed"]) (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftJammingEntryWitnesses
