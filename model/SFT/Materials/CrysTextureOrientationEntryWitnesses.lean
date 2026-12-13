import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.CrysTextureOrientation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.CrysTextureOrientationEntryWitnesses
open CrysTextureOrientation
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
def witnesses : List Witness := [⟨"orientation-parts","Two grains in one orientation and one in another form exact parts two-thirds and one-third.",test (distribution ["north","north","east"]) (· == [("east",1/3),("north",2/3)])⟩,⟨"complete-one","Every exact orientation part recomposes the complete One.",test (distribution ["a","b","a","c"]) (· == [("a",1/2),("b",1/4),("c",1/4)])⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CrysTextureOrientationEntryWitnesses

#print axioms SFT.Materials.CrysTextureOrientationEntryWitnesses.allWitnessesPass
