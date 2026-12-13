import SFT.Foundation.FoldDynamics
import SFT.Mathematics.ExactRatioRelations
import SFT.Host.Canonical
namespace SFT.SocialCollectiveSystems.DissipativeCycle
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation FoldDynamics
open SFT.Mathematics.ExactRatioRelations
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def partition := sumParts third twoThirds
def balance := compose partition (ratio 1 2 (by decide) (by decide))
def states : List Part := [third,twoThirds]
def reachesOne : Bool := states.any (fun p => p.numerator==p.denominator)
def partValue (p : Part) : Canonical.Value := .object [("numerator",.integer (.ofNat p.numerator)),("denominator",.integer (.ofNat p.denominator))]
def fractionValue (p : PositiveFraction) : Canonical.Value := .object [("numerator",.integer (.ofNat p.numerator)),("denominator",.integer (.ofNat p.denominator))]
def record : Canonical.Value := .object [
 ("states",.array (states.map partValue)),("images",.array ((states.map foldPart).map partValue)),
 ("partition",fractionValue partition),("balance",fractionValue balance),("reaches_one",.boolean reachesOne)]
theorem alternatingImages : foldPart third=twoThirds ∧ foldPart twoThirds=third := ⟨thirdFoldsToTwoThirds,twoThirdsFoldsToThird⟩
theorem completePartition : partition.numerator=1 ∧ partition.denominator=1 := ⟨rfl,rfl⟩
theorem balanceHalf : balance.numerator=1 ∧ balance.denominator=2 := ⟨rfl,rfl⟩
theorem exactPeriodTwo : iterate 2 third=third := firstTwoCycle
theorem leastPositivePeriod (n : Nat) (h : 0<n) (h2 : n<2) : iterate n third≠third := noSmallerPositiveReturn n h h2
theorem orbitClosed (n : Nat) : (iterate n third=third ∨ iterate n third=twoThirds) ∧ (iterate n twoThirds=third ∨ iterate n twoThirds=twoThirds) := by
 induction n with
 | zero => exact ⟨Or.inl rfl,Or.inr rfl⟩
 | succ n ih =>
  change (iterate n (foldPart third)=third ∨ iterate n (foldPart third)=twoThirds) ∧ (iterate n (foldPart twoThirds)=third ∨ iterate n (foldPart twoThirds)=twoThirds)
  rw [thirdFoldsToTwoThirds,twoThirdsFoldsToThird]
  exact ⟨ih.2,ih.1⟩
theorem neitherOne : third≠one ∧ twoThirds≠one := by
 constructor <;> intro h <;>
  have e : 3=1 := congrArg Part.denominator h
 · exact Nat.noConfusion (Nat.succ.inj e)
 · exact Nat.noConfusion (Nat.succ.inj e)
theorem neitherBalance : third≠halfOne ∧ twoThirds≠halfOne := by
 constructor <;> intro h <;>
  have e : 3=2 := congrArg Part.denominator h
 · exact Nat.noConfusion (Nat.succ.inj (Nat.succ.inj e))
 · exact Nat.noConfusion (Nat.succ.inj (Nat.succ.inj e))
theorem neverOne (n : Nat) : iterate n third≠one ∧ iterate n twoThirds≠one := by
 constructor
 · cases (orbitClosed n).1 with
   | inl h => exact fun e => neitherOne.1 (h.symm.trans e)
   | inr h => exact fun e => neitherOne.2 (h.symm.trans e)
 · cases (orbitClosed n).2 with
   | inl h => exact fun e => neitherOne.1 (h.symm.trans e)
   | inr h => exact fun e => neitherOne.2 (h.symm.trans e)
theorem neverBalance (n : Nat) : iterate n third≠halfOne ∧ iterate n twoThirds≠halfOne := by
 constructor
 · cases (orbitClosed n).1 with
   | inl h => exact fun e => neitherBalance.1 (h.symm.trans e)
   | inr h => exact fun e => neitherBalance.2 (h.symm.trans e)
 · cases (orbitClosed n).2 with
   | inl h => exact fun e => neitherBalance.1 (h.symm.trans e)
   | inr h => exact fun e => neitherBalance.2 (h.symm.trans e)
theorem originalMembership : reachesOne=false := rfl
end SFT.SocialCollectiveSystems.DissipativeCycle
