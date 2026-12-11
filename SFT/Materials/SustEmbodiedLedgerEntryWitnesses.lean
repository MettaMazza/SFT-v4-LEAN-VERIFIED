import SFT.Materials.SustEmbodiedLedger
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustEmbodiedLedgerEntryWitnesses
open SustEmbodiedLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"ledger","complete",test (embodied [("a","material",1,"s"),("b","energy",2,"s")] "scope") (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustEmbodiedLedgerEntryWitnesses
