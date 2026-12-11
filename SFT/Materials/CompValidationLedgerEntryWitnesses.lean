import SFT.Materials.CompValidationLedger
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompValidationLedgerEntryWitnesses
open CompValidationLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"validation","all rows",test (validation [("r1",1,1,"u","q","s"),("r2",1,2,"u","q","s")]) (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompValidationLedgerEntryWitnesses
