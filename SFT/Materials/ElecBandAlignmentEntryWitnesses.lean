import SFT.Materials.ElecBandAlignment
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecBandAlignmentEntryWitnesses
open ElecBandAlignment
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"offset","Offset two.",test (alignment 5 3 "first-above" "junction") (fun x => x.2.1 == some 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecBandAlignmentEntryWitnesses
