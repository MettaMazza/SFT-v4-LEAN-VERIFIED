import SFT.EarthEnvironment.TippingFoldLock
namespace SFT.EarthEnvironment.TippingFoldLockEntryWitnesses
open TippingFoldLock SFT.Foundation.ExactOperations
def imagesCheck : Bool := (foldPart left).numerator==1 && (foldPart left).denominator==2 && (foldPart right).numerator==1 && (foldPart right).denominator==2
def wholeCheck : Bool := partition.numerator==1 && partition.denominator==1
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

def witnesses : List Witness := [⟨"image","Both basins map to half-One.",imagesCheck⟩,⟨"whole","Basins complete One.",wholeCheck⟩]
theorem imagesCheckPassed : imagesCheck=true := rfl
theorem wholeCheckPassed : wholeCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.EarthEnvironment.TippingFoldLockEntryWitnesses
