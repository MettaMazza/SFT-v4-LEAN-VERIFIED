import SFT.Host.CollectionOperations
import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
import SFT.Materials.PhaseGlassArrest
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
open SFT.Host.CollectionOperations
namespace SFT.Materials.PhaseGlassArrestEntryWitnesses
open PhaseGlassArrest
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
def witnesses : List Witness := [⟨"arrest","Observation two closing before relaxation five forces kinetic arrest.",test (arrest 5 2 ["glass","glass"]) (fun x => (startsWith x.status "kinetically-arrested"))⟩,⟨"boundary","Equal observation and relaxation counts remain a distinct boundary.",test (arrest 3 3 ["a","b"]) (fun x => x.status == "relaxation-boundary-equality")⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseGlassArrestEntryWitnesses

#print axioms SFT.Materials.PhaseGlassArrestEntryWitnesses.allWitnessesPass
