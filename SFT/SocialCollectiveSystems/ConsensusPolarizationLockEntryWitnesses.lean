import SFT.SocialCollectiveSystems.ConsensusPolarizationLock
namespace SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryWitnesses
open SFT.EarthEnvironment.TippingFoldLock SFT.Foundation.ExactOperations
open ConsensusPolarizationLock
def imageCheck : Bool := (foldPart left).numerator==1 && (foldPart left).denominator==2 && (foldPart right).numerator==1 && (foldPart right).denominator==2
def distinctionCheck : Bool := labelsDistinct && !imageAloneIdentifiesPreimage
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"image","Both carriers map to half-One.",imageCheck⟩,⟨"distinction","Image alone cannot identify agreement.",distinctionCheck⟩]
theorem imageCheckPassed : imageCheck=true := rfl
theorem distinctionCheckPassed : distinctionCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryWitnesses
