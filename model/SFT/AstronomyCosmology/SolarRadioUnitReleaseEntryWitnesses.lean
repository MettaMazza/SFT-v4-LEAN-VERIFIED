import SFT.AstronomyCosmology.SolarRadioUnitRelease
namespace SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryWitnesses
open SolarRadioUnitRelease
def tenCheck : Bool := (depths 10).length==10
def unitCheck : Bool := (depths 10).all productCheck && exponent==1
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

def witnesses : List Witness := [⟨"ten","Ten generated depths are present.",tenCheck⟩,⟨"unit","Every size-frequency product is One.",unitCheck⟩]
theorem tenCheckPassed : tenCheck=true := rfl
theorem unitCheckPassed : unitCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryWitnesses
