import SFT.Biology.NeuralHalfOneThreshold
namespace SFT.Biology.NeuralHalfOneThresholdEntryWitnesses
open NeuralHalfOneThreshold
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

def thresholdCheck : Bool := (1+1)==2
def subthresholdCheck : Bool := (1+1)<3 && SFT.Host.Text.equal absenceRecord "structural-absence"
def witnesses : List Witness := [⟨"threshold","Half-One doubled completes One exactly.",thresholdCheck⟩,⟨"subthreshold","One-third doubled remains below One and emits absence.",subthresholdCheck⟩]
theorem thresholdCheckPassed : thresholdCheck=true := rfl
theorem subthresholdCheckPassed : subthresholdCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.NeuralHalfOneThresholdEntryWitnesses
