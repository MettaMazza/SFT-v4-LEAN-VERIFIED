import SFT.Foundation.HalfOneDerivation
import SFT.Biology.AutocatalyticIgnition
namespace SFT.Biology.NeuralHalfOneThreshold
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def ratioValue (n d : Nat) : Canonical.Value :=
 let r := AutocatalyticIgnition.fraction n d
 .object [("numerator",.integer (.ofNat r.1)),("denominator",.integer (.ofNat r.2))]
def absenceRecord : String := "structural-absence"
def eventRecord : String := "one-complete-event"
def refractoryRecord : String := "retained-separately"
def record : Canonical.Value := .object [
 ("least_activation",ratioValue 1 2),("completion",ratioValue (1+1) 2),
 ("below_control",ratioValue 1 3),("below_double",ratioValue (1+1) 3),
 ("below_output",.text absenceRecord),("event_output",.text eventRecord),
 ("refractory_record",.text refractoryRecord)]
def reachesOne (p : Part) : Prop := p.denominator≤p.numerator+p.numerator
def atOrAboveHalf (p : Part) : Prop := 1*p.denominator≤p.numerator*2
def belowHalf (p : Part) : Prop := p.numerator*2<1*p.denominator

theorem thresholdIff (p : Part) : reachesOne p ↔ atOrAboveHalf p := by
 change p.denominator≤p.numerator+p.numerator ↔ 1*p.denominator≤p.numerator*2
 rw [Nat.one_mul,Nat.mul_two]
theorem smallerIsIncomplete (p : Part) (h : belowHalf p) : ¬ reachesOne p := by
 change p.numerator*2<1*p.denominator at h
 rw [Nat.one_mul,Nat.mul_two] at h
 exact Nat.not_le_of_gt h
theorem halfCompletes : foldPart halfOne=one := halfFoldsToOne
theorem boundaryReached : reachesOne halfOne := Nat.le_refl 2
theorem exactCompletionIffHalf (p : Part) : ((selfJunction p).numerator=1 ∧ (selfJunction p).denominator=1) ↔ p=halfOne := by
 exact selfJunctionOneIff p
theorem oneThirdBelow : belowHalf (normalizePart 1 3 (by decide) (by decide)) := by
 change 2<3
 decide
theorem distinctEventAbsence : Text.equal eventRecord absenceRecord=false := rfl
theorem distinctRefractoryEvent : Text.equal refractoryRecord eventRecord=false := rfl
theorem distinctRefractoryAbsence : Text.equal refractoryRecord absenceRecord=false := rfl
end SFT.Biology.NeuralHalfOneThreshold
