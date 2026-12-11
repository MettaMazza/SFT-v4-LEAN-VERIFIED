import SFT.Materials.SustDurabilityExtension
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustDurabilityExtensionEntryWitnesses
open SustDurabilityExtension
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"durability","trace",test (durability "i" 1 2 ["repair"] ["test"]) (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustDurabilityExtensionEntryWitnesses
