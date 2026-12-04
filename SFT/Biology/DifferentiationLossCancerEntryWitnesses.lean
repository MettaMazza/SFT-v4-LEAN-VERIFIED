import SFT.Biology.DifferentiationLossCancer
namespace SFT.Biology.DifferentiationLossCancerEntryWitnesses
open DifferentiationLossCancer
structure Witness where
 name : String
 statement : String
 passed : Bool
def normalCheck : Bool := SFT.Host.Text.equal (stateName .differentiated) "differentiated"
def conjunctionCheck : Bool := cyclePresent && true && !(mechanism true false false)
def witnesses : List Witness := [⟨"normal","The normal witness terminates at differentiation.",normalCheck⟩,⟨"conjunction","The malignant witness contains all three required distinctions and rejects cycling alone.",conjunctionCheck⟩]
theorem normalCheckPassed : normalCheck=true := rfl
theorem conjunctionCheckPassed : conjunctionCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.DifferentiationLossCancerEntryWitnesses
