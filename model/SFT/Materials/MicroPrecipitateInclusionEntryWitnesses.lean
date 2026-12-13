import SFT.Host.CollectionOperations
import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
import SFT.Materials.MicroPrecipitateInclusion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
open SFT.Host.CollectionOperations
namespace SFT.Materials.MicroPrecipitateInclusionEntryWitnesses
open MicroPrecipitateInclusion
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
def witnesses : List Witness := [⟨"coherent","Equal recurrences force a coherent boundary.",test (inclusion 3 3 6) (fun x => x.classification == "coherent")⟩,⟨"bounded-classes","A common return within span is semicoherent; beyond span is explicitly incoherent at that scope.",test (inclusion 2 3 6) (fun x => (startsWith x.classification "semicoherent")) && test (inclusion 2 3 5) (fun x => (startsWith x.classification "incoherent"))⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroPrecipitateInclusionEntryWitnesses

#print axioms SFT.Materials.MicroPrecipitateInclusionEntryWitnesses.allWitnessesPass
