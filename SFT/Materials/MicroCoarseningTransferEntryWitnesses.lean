import SFT.Materials.MicroCoarseningTransfer
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroCoarseningTransferEntryWitnesses
open MicroCoarseningTransfer
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"conserved-transfer","Complete transfer of two units from the smaller carrier to the larger preserves five total units.",test (coarsen [2,3] 1 2 2) (·.conserved)⟩,⟨"donor-absence","A fully transferred donor becomes structural absence and particle count falls from two to one.",test (coarsen [2,3] 1 2 2) (fun x => x.finalSizes == [none,some 5] && x.surviving == 1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroCoarseningTransferEntryWitnesses
