import SFT.Host.CollectionOperations
import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
import SFT.Materials.PhaseReconstructive
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
open SFT.Host.CollectionOperations
namespace SFT.Materials.PhaseReconstructiveEntryWitnesses
open PhaseReconstructive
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

open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"topology","Replacing bond a-b with a-c changes topology while retaining all atoms.",test (reconstruct ["a","b","c"] [["a","b"],["b","c"]] [["a","c"],["b","c"]]) (·.changed)⟩,⟨"carrier","The reconstructive map conserves the atom carrier.",test (reconstruct ["a","b","c"] [["a","b"]] [["a","c"]]) (·.conserved)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel

#print axioms SFT.Materials.PhaseReconstructiveEntryWitnesses.allWitnessesPass
