import SFT.Foundation.FoldFibres
import SFT.Host.Canonical
namespace SFT.Medicine.PlaceboExpectationFibre
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation FoldDynamics
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def bodily : Part := normalizePart 1 4 (by decide) (by decide)
def expectation : Part := normalizePart 3 4 (by decide) (by decide)
def orientations : List String := ["toward-available-benefit","toward-available-harm"]
def partValue (p : Part) : Canonical.Value := .object [
 ("numerator",.integer (.ofNat p.numerator)),("denominator",.integer (.ofNat p.denominator))]
def joint := sumParts bodily expectation
def record : Canonical.Value := .object [
 ("bodily_carrier",partValue bodily),("expectation_carrier",partValue expectation),
 ("joint_carrier",.object [("numerator",.integer (.ofNat joint.numerator)),("denominator",.integer (.ofNat joint.denominator))]),
 ("bodily_image",partValue (foldPart bodily)),("expectation_image",partValue (foldPart expectation)),
 ("common_image",partValue halfOne),("orientations",.array (orientations.map Canonical.Value.text))]

theorem bodilyImage : foldPart bodily=halfOne := rfl
theorem expectationImage : foldPart expectation=halfOne := rfl
theorem pairCompletesOne : joint.numerator=1 ∧ joint.denominator=1 := ⟨rfl,rfl⟩
theorem generatedBodily : (preimages halfOne).1=bodily := rfl
theorem generatedExpectation : (preimages halfOne).2=expectation := rfl
theorem completeHalfOneFibre (p : Part) : foldPart p=halfOne ↔ p=bodily ∨ p=expectation :=
 FoldFibres.exactTwoPreimages p halfOne
theorem carriersDistinct : bodily≠expectation := by
 intro h
 have e : 1=3 := congrArg Part.numerator h
 exact Nat.noConfusion (Nat.succ.inj e)
theorem orientationsDistinct : Text.equal (orientations.headD "") ((orientations.drop 1).headD "")=false := rfl
end SFT.Medicine.PlaceboExpectationFibre
