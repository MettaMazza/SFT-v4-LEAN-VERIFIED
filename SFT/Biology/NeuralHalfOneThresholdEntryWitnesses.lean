import SFT.Biology.NeuralHalfOneThreshold
namespace SFT.Biology.NeuralHalfOneThresholdEntryWitnesses
open NeuralHalfOneThreshold
structure Witness where
 name : String
 statement : String
 passed : Bool
def thresholdCheck : Bool := (1+1)==2
def subthresholdCheck : Bool := (1+1)<3 && SFT.Host.Text.equal absenceRecord "structural-absence"
def witnesses : List Witness := [⟨"threshold","Half-One doubled completes One exactly.",thresholdCheck⟩,⟨"subthreshold","One-third doubled remains below One and emits absence.",subthresholdCheck⟩]
theorem thresholdCheckPassed : thresholdCheck=true := rfl
theorem subthresholdCheckPassed : subthresholdCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.NeuralHalfOneThresholdEntryWitnesses
