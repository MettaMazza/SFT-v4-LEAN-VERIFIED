import SFT.SocialCollectiveSystems.ConsensusPolarizationLock
namespace SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryWitnesses
open SFT.EarthEnvironment.TippingFoldLock SFT.Foundation.ExactOperations
open ConsensusPolarizationLock
def imageCheck : Bool := (foldPart left).numerator==1 && (foldPart left).denominator==2 && (foldPart right).numerator==1 && (foldPart right).denominator==2
def distinctionCheck : Bool := labelsDistinct && !imageAloneIdentifiesPreimage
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

def witnesses : List Witness := [⟨"image","Both carriers map to half-One.",imageCheck⟩,⟨"distinction","Image alone cannot identify agreement.",distinctionCheck⟩]
theorem imageCheckPassed : imageCheck=true := rfl
theorem distinctionCheckPassed : distinctionCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryWitnesses
