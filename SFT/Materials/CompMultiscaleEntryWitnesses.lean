import SFT.Materials.CompMultiscale
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompMultiscaleEntryWitnesses
open CompMultiscale
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"multiscale","composition",test (scales ["micro","macro"] ["m1","m2"] [["m1","m2"]]) (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompMultiscaleEntryWitnesses
