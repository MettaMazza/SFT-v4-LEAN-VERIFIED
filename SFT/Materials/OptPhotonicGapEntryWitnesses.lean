import SFT.Materials.OptPhotonicGap
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptPhotonicGapEntryWitnesses
open OptPhotonicGap
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"gap","Exact gap width four.",test (gap 2 6 4 "periodic" "defect") (fun x => x.2.2.1 == 4)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptPhotonicGapEntryWitnesses
