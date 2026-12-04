import SFT.SocialCollectiveSystems.DissipativeCycle
namespace SFT.SocialCollectiveSystems.DissipativeCycleEntryWitnesses
open SFT.Foundation.FoldDynamics SFT.Foundation.ExactOperations DissipativeCycle
def cycleCheck : Bool := (foldPart third).numerator==2 && (foldPart third).denominator==3 && (foldPart twoThirds).numerator==1 && (foldPart twoThirds).denominator==3
def balanceCheck : Bool := partition.numerator==partition.denominator && balance.numerator==1 && balance.denominator==2 && !reachesOne
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"cycle","States alternate.",cycleCheck⟩,⟨"balance","States complete One and balance at half-One.",balanceCheck⟩]
theorem cycleCheckPassed : cycleCheck=true := rfl
theorem balanceCheckPassed : balanceCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.SocialCollectiveSystems.DissipativeCycleEntryWitnesses
