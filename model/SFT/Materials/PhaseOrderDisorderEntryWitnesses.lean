import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.PhaseOrderDisorder
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.PhaseOrderDisorderEntryWitnesses
open PhaseOrderDisorder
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
def witnesses : List Witness := [⟨"partial-disorder","Swapping two of four sites retains exact matching and reassigned halves.",test (orderResult ["a","b","a","b"] ["a","a","b","b"]) (fun x => x.matchingPart == some (1/2))⟩,⟨"carrier","Order comparison preserves the same constituent multiset.",test (orderResult ["a","b"] ["b","a"]) (·.conserved)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel

#print axioms SFT.Materials.PhaseOrderDisorderEntryWitnesses.allWitnessesPass
