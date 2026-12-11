import SFT.Materials.SustReuseRemanufacture
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustReuseRemanufactureEntryWitnesses
open SustReuseRemanufacture
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"reuse","identity",test (reuse "i" ["a","b"] ["repair"] ["inspect-a","inspect-b"]) (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustReuseRemanufactureEntryWitnesses
