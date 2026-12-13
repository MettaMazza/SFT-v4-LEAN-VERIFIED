import SFT.Physics.InverseSquare
namespace SFT.Physics.InverseSquareWitnesses
open SFT.Foundation.ExactOperations SFT.Physics.InverseSquare SFT.Physics.BoundaryGrowth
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


def one : PositiveFraction := normalizePositive 1 1 (by decide) (by decide)
def originalSource : PositiveFraction := normalizePositive 5 7 (by decide) (by decide)
def originalDistance : PositiveFraction := normalizePositive 4 3 (by decide) (by decide)
def doubleCheck : Bool := match response (.fraction (asFraction one)) (.fraction (asFraction two)) with
 | .error _ => false
 | .ok value => (value.numerator,value.denominator)==(1,4)
def tripleCheck : Bool := match response (.fraction (asFraction one)) (.fraction (asFraction three)) with
 | .error _ => false
 | .ok value => (value.numerator,value.denominator)==(1,9)
def conservationCheck : Bool := match response (.fraction (asFraction originalSource)) (.fraction (asFraction originalDistance)) with
 | .error _ => false
 | .ok value => let recomposed := BoundaryGrowth.multiply value (BoundaryGrowth.multiply originalDistance originalDistance)
                (recomposed.numerator,recomposed.denominator)==(5,7)
def witnesses : List Witness := [⟨"two-distance-ratio","At twice the distance, one source is distributed over four pair cells.",doubleCheck⟩,⟨"three-distance-ratio","At three times the distance, one source is distributed over nine pair cells.",tripleCheck⟩,⟨"conservation","Response per cell recomposed with complete pair support returns the unchanged source.",conservationCheck⟩]
theorem doubleCheckPassed : doubleCheck=true := rfl
theorem tripleCheckPassed : tripleCheck=true := rfl
theorem conservationCheckPassed : conservationCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.InverseSquareWitnesses
