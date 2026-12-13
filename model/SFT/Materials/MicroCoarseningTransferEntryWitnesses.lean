import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.MicroCoarseningTransfer
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.MicroCoarseningTransferEntryWitnesses
open MicroCoarseningTransfer
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"conserved-transfer","Complete transfer of two units from the smaller carrier to the larger preserves five total units.",test (coarsen [2,3] 1 2 2) (·.conserved)⟩,⟨"donor-absence","A fully transferred donor becomes structural absence and particle count falls from two to one.",test (coarsen [2,3] 1 2 2) (fun x => x.finalSizes == [none,some 5] && x.surviving == 1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroCoarseningTransferEntryWitnesses

#print axioms SFT.Materials.MicroCoarseningTransferEntryWitnesses.allWitnessesPass
