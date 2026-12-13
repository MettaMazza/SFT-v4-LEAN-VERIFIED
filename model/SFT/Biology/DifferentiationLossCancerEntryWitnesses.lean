import SFT.Biology.DifferentiationLossCancer
namespace SFT.Biology.DifferentiationLossCancerEntryWitnesses
open DifferentiationLossCancer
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

def normalCheck : Bool := SFT.Host.Text.equal (stateName .differentiated) "differentiated"
def conjunctionCheck : Bool := cyclePresent && true && !(mechanism true false false)
def witnesses : List Witness := [⟨"normal","The normal witness terminates at differentiation.",normalCheck⟩,⟨"conjunction","The malignant witness contains all three required distinctions and rejects cycling alone.",conjunctionCheck⟩]
theorem normalCheckPassed : normalCheck=true := rfl
theorem conjunctionCheckPassed : conjunctionCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.DifferentiationLossCancerEntryWitnesses
