import SFT.Physics.PrecisionValidationWitnesses
import SFT.Host.Text
namespace SFT.Physics.EWValidationWitnesses
set_option maxRecDepth 20000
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

def onShellCheck : Bool := match PrecisionValidationWitnesses.electroweak with
 | .ok v => v.1
 | .error _ => false
def compatibleCheck : Bool := match PrecisionValidationWitnesses.electroweak with
 | .ok v => v.2.1
 | .error _ => false
def tensionCheck : Bool := match PrecisionValidationWitnesses.electroweak with
 | .ok v => !v.2.2
 | .error _ => false
def classificationCheck : Bool := match PrecisionValidationWitnesses.electroweak with
 | .ok v => SFT.Host.Text.equal (if v.1 && v.2.1 && !v.2.2 then
     "on-shell-pass__compatible-w-mass-pass__all-input-w-mass-tension-retained"
     else "electroweak-comparison-classification-changed")
     "on-shell-pass__compatible-w-mass-pass__all-input-w-mass-tension-retained"
 | .error _ => false
def witnesses : List Witness := [⟨"on-shell-pass","The sealed sin-squared share lies inside the exact PDG on-shell interval.",onShellCheck⟩,⟨"compatible-wz-pass","The sealed complement lies inside the compatible-input W/Z squared interval.",compatibleCheck⟩,⟨"all-input-tension-retained","The all-input W/Z squared interval is disjoint and remains explicit.",tensionCheck⟩,⟨"complete-classification","The exact three-way classification is stable.",classificationCheck⟩]
theorem onShellCheckPassed : onShellCheck=true := rfl
theorem compatibleCheckPassed : compatibleCheck=true := rfl
theorem tensionCheckPassed : tensionCheck=true := rfl
theorem classificationCheckPassed : classificationCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.EWValidationWitnesses
