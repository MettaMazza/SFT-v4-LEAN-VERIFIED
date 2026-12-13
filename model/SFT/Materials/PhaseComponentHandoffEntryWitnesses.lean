import SFT.Host.CollectionOperations
import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
import SFT.Materials.PhaseComponentHandoff
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
open SFT.Host.CollectionOperations
namespace SFT.Materials.PhaseComponentHandoffEntryWitnesses
open PhaseComponentHandoff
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
def witnesses : List Witness := [⟨"equal-handoff","Two distinct phases with the same component tokens satisfy coexistence handoff.",test (handoff [("alpha",[("x",2),("y",3)]),("beta",[("x",2),("y",3)])]) (·.equal)⟩,⟨"distinct-phases","Phase identities remain held after component comparison.",test (handoff [("alpha",[("x",2)]),("beta",[("x",2)])]) (·.retained)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseComponentHandoffEntryWitnesses

#print axioms SFT.Materials.PhaseComponentHandoffEntryWitnesses.allWitnessesPass
