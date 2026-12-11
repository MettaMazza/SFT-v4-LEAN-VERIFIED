import SFT.Materials.NanoCompositeInterface
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoCompositeInterfaceEntryWitnesses
open NanoCompositeInterface
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"interface","exact density",test (composite 3 2 4 "matrix" "inclusion") (fun x => x.2.2.2.2.2.1 == 4/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoCompositeInterfaceEntryWitnesses
