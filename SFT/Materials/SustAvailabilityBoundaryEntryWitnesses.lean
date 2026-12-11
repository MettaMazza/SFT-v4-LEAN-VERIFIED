import SFT.Materials.SustAvailabilityBoundary
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustAvailabilityBoundaryEntryWitnesses
open SustAvailabilityBoundary
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"availability","held",test (availability "m" 2 3 "period" "source") (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustAvailabilityBoundaryEntryWitnesses
