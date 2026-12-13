import SFT.Physics.AtomicPostsealMeasurement
namespace SFT.Physics.CubicPostsealValidationWitnesses
open AtomicPostsealMeasurement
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

def witnesses : List Witness := [⟨"formal-count","The formal law remains exactly six.",formalCountCheck⟩,⟨"complete-nist-row","The registered NIST count is exactly six.",observedCountCheck⟩,⟨"postseal-equality","The sealed and observed positive counts are identical.",cubicEqualityCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (formalCountCheck && observedCountCheck && cubicEqualityCheck && true)=true
 rw [formalCountCheckPassed,observedCountCheckPassed,cubicEqualityCheckPassed]
 rfl
end SFT.Physics.CubicPostsealValidationWitnesses
