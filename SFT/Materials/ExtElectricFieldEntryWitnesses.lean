import SFT.Materials.ExtElectricField
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ExtElectricFieldEntryWitnesses
open ExtElectricField
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ExtLedgerLaws
def witnesses : List Witness := [⟨"electric","field",test (electric "s" [1,2] ["a","b"] [["a","b"]] "m" "u") (fun x => x.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ExtElectricFieldEntryWitnesses
