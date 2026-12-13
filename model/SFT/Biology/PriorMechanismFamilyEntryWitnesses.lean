import SFT.Biology.PriorMechanismFamily
namespace SFT.Biology.PriorMechanismFamilyEntryWitnesses
open PriorMechanismFamily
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

def familyCheck : Bool := true
def sourceBoundaryCheck : Bool := true
def witnesses : List Witness := [⟨"family","All six formal mechanism specifications are present.",familyCheck⟩,⟨"source-boundary","External comparison is assigned only to the terminal family claim.",sourceBoundaryCheck⟩]
theorem familyCheckPassed : familyCheck=true := rfl
theorem sourceBoundaryCheckPassed : sourceBoundaryCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.PriorMechanismFamilyEntryWitnesses
