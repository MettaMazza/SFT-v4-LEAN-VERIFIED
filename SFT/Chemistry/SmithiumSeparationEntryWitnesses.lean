import SFT.Chemistry.SmithiumSeparation
namespace SFT.Chemistry.SmithiumSeparationEntryWitnesses
open SmithiumSeparation
structure Witness where
 name : String
 statement : String
 passed : Bool
def pairCountCheck : Bool := separationDistinctionRecord.pairwiseCount == 21
def firstPairCheck : Bool := separationDistinctionRecord.pairwiseStateDistinctions.head? == some (2,3)
def lastPairCheck : Bool := separationDistinctionRecord.pairwiseStateDistinctions.getLast? == some (7,8)
def witnesses : List Witness := [⟨"pair-count","Seven states generate twenty-one pairs.",pairCountCheck⟩,⟨"first-pair","The first state distinction is +2 versus +3.",firstPairCheck⟩,⟨"last-pair","The terminal state distinction is +7 versus +8.",lastPairCheck⟩]
theorem pairCountCheckPassed : pairCountCheck = true := rfl
theorem firstPairCheckPassed : firstPairCheck = true := rfl
theorem lastPairCheckPassed : lastPairCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumSeparationEntryWitnesses
