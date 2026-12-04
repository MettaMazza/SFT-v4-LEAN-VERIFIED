import SFT.Foundation.FoldFibres
import SFT.Host.Canonical
namespace SFT.EarthEnvironment.TippingFoldLock
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation FoldDynamics
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def left : Part := normalizePart 1 4 (by decide) (by decide)
def right : Part := normalizePart 3 4 (by decide) (by decide)
def partValue (p : Part) : Canonical.Value := .object [
 ("numerator",.integer (.ofNat p.numerator)),("denominator",.integer (.ofNat p.denominator))]
def partition := sumParts left right
def foldSteps : Nat := 1
def record : Canonical.Value := .object [
 ("basins",.array [partValue left,partValue right]),
 ("images",.array [partValue (foldPart left),partValue (foldPart right)]),
 ("lock",partValue halfOne),
 ("partition",.object [("numerator",.integer (.ofNat partition.numerator)),("denominator",.integer (.ofNat partition.denominator))]),
 ("fold_steps",.integer (.ofNat foldSteps))]

theorem leftImage : foldPart left=halfOne := rfl
theorem rightImage : foldPart right=halfOne := rfl
theorem completePartition : partition.numerator=1 ∧ partition.denominator=1 := ⟨rfl,rfl⟩
theorem generatedLeft : (preimages halfOne).1=left := rfl
theorem generatedRight : (preimages halfOne).2=right := rfl
theorem completeLockFibre (p : Part) : foldPart p=halfOne ↔ p=left ∨ p=right :=
 FoldFibres.exactTwoPreimages p halfOne
theorem basinsDistinct : left≠right := by
 intro h
 have e : 1=3 := congrArg Part.numerator h
 exact Nat.noConfusion (Nat.succ.inj e)
theorem leftNotAlreadyLocked : left≠halfOne := by
 intro h
 have e : 4=2 := congrArg Part.denominator h
 exact Nat.noConfusion (Nat.succ.inj (Nat.succ.inj e))
theorem rightNotAlreadyLocked : right≠halfOne := by
 intro h
 have e : 4=2 := congrArg Part.denominator h
 exact Nat.noConfusion (Nat.succ.inj (Nat.succ.inj e))
theorem oneFoldCrossing : foldSteps=1 ∧ foldPart left=halfOne ∧ foldPart right=halfOne := ⟨rfl,leftImage,rightImage⟩
end SFT.EarthEnvironment.TippingFoldLock
