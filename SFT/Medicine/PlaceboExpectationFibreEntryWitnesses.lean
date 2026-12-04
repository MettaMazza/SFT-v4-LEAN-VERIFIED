import SFT.Medicine.PlaceboExpectationFibre
namespace SFT.Medicine.PlaceboExpectationFibreEntryWitnesses
open PlaceboExpectationFibre
open SFT.Foundation.ExactOperations
def imagesCheck : Bool := (foldPart bodily).numerator==1 && (foldPart bodily).denominator==2 && (foldPart expectation).numerator==1 && (foldPart expectation).denominator==2
def wholeCheck : Bool := joint.numerator==1 && joint.denominator==1
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"images","Both exact carriers map to half-One.",imagesCheck⟩,⟨"whole","The retained pair completes One.",wholeCheck⟩]
theorem imagesCheckPassed : imagesCheck=true := rfl
theorem wholeCheckPassed : wholeCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Medicine.PlaceboExpectationFibreEntryWitnesses
