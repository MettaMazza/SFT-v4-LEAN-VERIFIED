import SFT.EarthEnvironment.TippingFoldLock
namespace SFT.SocialCollectiveSystems.ConsensusPolarizationLock
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation FoldDynamics
open SFT.EarthEnvironment.TippingFoldLock (left right partValue)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def partition := sumParts left right
def labelsDistinct : Bool := true
def imageAloneIdentifiesPreimage : Bool := false
def record : Canonical.Value := .object [
 ("preimages",.array [partValue left,partValue right]),
 ("images",.array [partValue (foldPart left),partValue (foldPart right)]),
 ("partition",.object [("numerator",.integer (.ofNat partition.numerator)),("denominator",.integer (.ofNat partition.denominator))]),
 ("labels_distinct",.boolean labelsDistinct),("image_alone_identifies_preimage",.boolean imageAloneIdentifiesPreimage)]
theorem commonHalfImage : foldPart left=halfOne ∧ foldPart right=halfOne :=
 ⟨SFT.EarthEnvironment.TippingFoldLock.leftImage,SFT.EarthEnvironment.TippingFoldLock.rightImage⟩
theorem distinctPreimages : left≠right := SFT.EarthEnvironment.TippingFoldLock.basinsDistinct
theorem completePartition : partition.numerator=1 ∧ partition.denominator=1 := ⟨rfl,rfl⟩
theorem exactFibre (p : Part) : foldPart p=halfOne ↔ p=left ∨ p=right :=
 SFT.EarthEnvironment.TippingFoldLock.completeLockFibre p
theorem imageCannotRecoverBoth (recover : Part → Part)
 (hl : recover (foldPart left)=left) (hr : recover (foldPart right)=right) : False := by
 have e : left=right := hl.symm.trans hr
 exact distinctPreimages e
theorem originalFlags : labelsDistinct=true ∧ imageAloneIdentifiesPreimage=false := ⟨rfl,rfl⟩
end SFT.SocialCollectiveSystems.ConsensusPolarizationLock
