import SFT.Materials.OptReflectionTransmission
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptReflectionTransmissionEntryWitnesses
open OptReflectionTransmission
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"reflection","Exact reflection quarter.",test (reflection 8 2 3 3 "normal") (fun x => x.2.2.2.2.2.1 == 1/4)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptReflectionTransmissionEntryWitnesses
