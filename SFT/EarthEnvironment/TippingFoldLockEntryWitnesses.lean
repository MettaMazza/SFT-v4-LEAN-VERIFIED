import SFT.EarthEnvironment.TippingFoldLock
namespace SFT.EarthEnvironment.TippingFoldLockEntryWitnesses
open TippingFoldLock SFT.Foundation.ExactOperations
def imagesCheck : Bool := (foldPart left).numerator==1 && (foldPart left).denominator==2 && (foldPart right).numerator==1 && (foldPart right).denominator==2
def wholeCheck : Bool := partition.numerator==1 && partition.denominator==1
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"image","Both basins map to half-One.",imagesCheck⟩,⟨"whole","Basins complete One.",wholeCheck⟩]
theorem imagesCheckPassed : imagesCheck=true := rfl
theorem wholeCheckPassed : wholeCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.EarthEnvironment.TippingFoldLockEntryWitnesses
