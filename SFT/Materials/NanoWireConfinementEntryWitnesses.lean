import SFT.Materials.NanoWireConfinement
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoWireConfinementEntryWitnesses
open NanoWireConfinement
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"wire","one-dimensional confinement",test (wire 5 1 1 ["left","right"]) (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoWireConfinementEntryWitnesses
