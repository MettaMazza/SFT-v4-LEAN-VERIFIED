import SFT.Mathematics.ExactRatioRelations
import SFT.Host.Canonical
namespace SFT.AstronomyCosmology.LithiumDepletion
open SFT.Foundation.ExactOperations SFT.Mathematics.ExactRatioRelations SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def prior : PositiveFraction := ratio 3 16 (by decide) (by decide)
def processingShare : PositiveFraction := ratio 1 2 (by decide) (by decide)
def surface : PositiveFraction := compose prior processingShare
def restored : PositiveFraction := compose surface (ratio 2 1 (by decide) (by decide))
def fractionValue (q : PositiveFraction) : Canonical.Value := .object [
 ("numerator",.integer (.ofNat q.numerator)),("denominator",.integer (.ofNat q.denominator))]
def record : Canonical.Value := .object [
 ("prior",fractionValue prior),("processing_share",fractionValue processingShare),
 ("surface",fractionValue surface),("restored",fractionValue restored)]
theorem priorCounts : prior.numerator=3 ∧ prior.denominator=16 := ⟨rfl,rfl⟩
theorem halfShare : processingShare.numerator=1 ∧ processingShare.denominator=2 := ⟨rfl,rfl⟩
theorem surfaceCounts : surface.numerator=3 ∧ surface.denominator=32 := ⟨rfl,rfl⟩
theorem restoredPrior : restored=prior := rfl
def processed : Nat → PositiveFraction
 | 0 => prior
 | k+1 => compose (processed k) processingShare
theorem firstProcessing : processed 1=surface := rfl
theorem finiteProcessingValue (k : Nat) :
 3*(processed k).denominator=(processed k).numerator*(16*2^k) := by
 induction k with
 | zero => rfl
 | succ k ih =>
  have h := composeRepresents (processed k) processingShare 3 (16*2^k) 1 2 ih (by rfl)
  change (3*1)*(processed (k+1)).denominator=(processed (k+1)).numerator*((16*2^k)*2) at h
  rw [Nat.mul_one, SFT.Foundation.FractionReduction.mulAssoc, ← Nat.pow_succ] at h
  exact h
end SFT.AstronomyCosmology.LithiumDepletion
