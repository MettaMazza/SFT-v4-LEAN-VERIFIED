import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.CrysShortRangeDiffuse
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.CrysShortRangeDiffuseEntryWitnesses
open CrysShortRangeDiffuse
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

open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"lag-ledger","The complete lag-one pair ledger of ABAC retains three distinct exact pair classes.",test (lagPairs ["A","B","A","C"] 1) (fun x => x.length == 3)⟩,⟨"diffuse-distinction","A locally varied word retains more lag-one pair classes than a single-label recurrence.",test (diffuse ["A","B","A","C"]) (fun x => test (diffuse ["A","A","A","A"]) (fun y => decide ((x.headD (0,0)).2 > (y.headD (0,0)).2)))⟩]
attribute [local instance] SFT.Materials.CrystallographyLaws.pairOrder
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CrysShortRangeDiffuseEntryWitnesses

#print axioms SFT.Materials.CrysShortRangeDiffuseEntryWitnesses.allWitnessesPass
