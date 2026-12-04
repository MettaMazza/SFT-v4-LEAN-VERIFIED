import SFT.SocialCollectiveSystems.ConsensusPolarizationLock
namespace SFT.CrossBranchSynthesis.CommonLockIdentity
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation FoldDynamics
open SFT.EarthEnvironment.TippingFoldLock (left right partValue)
def substanceIdentityClaimed : Bool := false
def partition : Part := ExactOperations.one
def foldCheck : Bool :=
 (foldPart left).numerator == 1 && (foldPart left).denominator == 2 &&
 (foldPart right).numerator == 1 && (foldPart right).denominator == 2 &&
 partition.numerator == 1 && partition.denominator == 1
def typesCheck : Bool := !substanceIdentityClaimed
def record : Canonical.Value := .object [
 ("preimages",.array [partValue left,partValue right]),
 ("common_image",.array [partValue (foldPart left),partValue (foldPart right)]),
 ("partition",partValue partition),("substance_identity_claimed",.boolean substanceIdentityClaimed)]
theorem originalFoldWitness : foldCheck = true := rfl
theorem originalTypesWitness : typesCheck = true := rfl
theorem commonImages : foldPart left=halfOne ∧ foldPart right=halfOne :=
 SFT.SocialCollectiveSystems.ConsensusPolarizationLock.commonHalfImage
theorem completeCommonFibre (p : Part) : foldPart p=halfOne ↔ p=left ∨ p=right :=
 SFT.SocialCollectiveSystems.ConsensusPolarizationLock.exactFibre p
theorem distinctSourceParts : left≠right :=
 SFT.SocialCollectiveSystems.ConsensusPolarizationLock.distinctPreimages
theorem exactPartition : partition.numerator=1 ∧ partition.denominator=1 := ⟨rfl,rfl⟩
theorem retainedPartitionSum : (sumParts left right).numerator=partition.numerator ∧
 (sumParts left right).denominator=partition.denominator :=
 SFT.SocialCollectiveSystems.ConsensusPolarizationLock.completePartition
theorem noSubstanceCollapse : substanceIdentityClaimed=false := rfl
end SFT.CrossBranchSynthesis.CommonLockIdentity
