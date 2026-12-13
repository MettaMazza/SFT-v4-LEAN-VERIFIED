import SFT.AstronomyCosmology.LithiumDepletion
namespace SFT.AstronomyCosmology.LithiumDepletionEntryWitnesses
open LithiumDepletion
def halfCheck : Bool := surface.numerator==3 && surface.denominator==32
def restoreCheck : Bool := restored.numerator==prior.numerator && restored.denominator==prior.denominator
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

def witnesses : List Witness := [⟨"half","The surface carrier is three-thirty-seconds.",halfCheck⟩,⟨"restore","Doubling restores the prior carrier.",restoreCheck⟩]
theorem halfCheckPassed : halfCheck=true := rfl
theorem restoreCheckPassed : restoreCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.AstronomyCosmology.LithiumDepletionEntryWitnesses
