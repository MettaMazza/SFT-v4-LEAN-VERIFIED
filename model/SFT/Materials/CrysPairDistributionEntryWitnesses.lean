import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.PairDistanceLaw
import SFT.Materials.CrysPairDistribution
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.CrysPairDistributionEntryWitnesses
open CrysPairDistribution PairDistanceLaw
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
def witnesses : List Witness := [⟨"pair-multiplicity","Positions one, two and four reconstruct separations one, two and three with exact thirds.",test (pairDistribution [1,2,4]) (· == [(1,1/3),(2,1/3),(3,1/3)])⟩,⟨"translation-invariance","Translation preserves the complete pair distribution.",test (pairDistribution [1,3,6,10]) (fun x => test (pairDistribution [5,7,10,14]) (fun y => x == y))⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CrysPairDistributionEntryWitnesses

#print axioms SFT.Materials.CrysPairDistributionEntryWitnesses.allWitnessesPass
