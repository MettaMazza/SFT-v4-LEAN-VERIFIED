import SFT.Materials.NanoQuantumDot
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoQuantumDotEntryWitnesses
open NanoQuantumDot
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"dot","finite support",test (dot 5 4 "exciton" ["ground","excited"]) (fun x => x.2.2.2.2.1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoQuantumDotEntryWitnesses
