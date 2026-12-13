import SFT.Biology.SomaticGermlineOrbit
namespace SFT.Biology.SomaticGermlineOrbitEntryWitnesses
open SomaticGermlineOrbit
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

def threeStepCheck : Bool :=
 let result := transient 3 (seed 3 3 (by decide))
 result.1.length==3 && result.2.numerator==1 && result.2.denominator==3
def recurrenceCheck : Bool := match SFT.Physics.FoldFirstReturn.firstReturn (unit 3 (by decide)) with
 | .error _ => false
 | .ok trace => match trace.reverse with
   | [] => false
   | last::_ => last.numerator==1 && last.denominator==3
def witnesses : List Witness := [⟨"three-step","The 1/24 witness reaches 1/3 after exactly three Fold steps.",threeStepCheck⟩,⟨"recurrence","The odd carrier returns exactly.",recurrenceCheck⟩]
theorem threeStepCheckPassed : threeStepCheck=true := rfl
theorem recurrenceCheckPassed : recurrenceCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.SomaticGermlineOrbitEntryWitnesses
