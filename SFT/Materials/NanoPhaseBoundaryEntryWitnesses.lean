import SFT.Materials.NanoPhaseBoundary
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoPhaseBoundaryEntryWitnesses
open NanoPhaseBoundary
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"phase","conditional boundary",test (phaseBoundary "three-unit-particle" 1 (3/2) 2 "ordered" "disordered" "exact-calorimetry") (fun x => x.2.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoPhaseBoundaryEntryWitnesses
