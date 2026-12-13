import SFT.Physics.CoupledMapCriticality
namespace SFT.Physics.CoupledMapCriticalityCertificate
open CoupledMapCriticality LeptonIntervals
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000
set_option genInjectivity false in
structure ThresholdRow where
 labelCount : Nat
 threshold : Rat
 below : Rat
 above : Rat
 belowMultiplier : Rat
 boundaryMultiplier : Rat
 aboveMultiplier : Rat
 classes : List String

theorem ThresholdRow.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : ThresholdRow.mk x0 x1 x2 x3 x4 x5 x6 x7 = ThresholdRow.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ThresholdRow.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : ThresholdRow.mk x0 x1 x2 x3 x4 x5 x6 x7 = ThresholdRow.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact ThresholdRow.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl

set_option genInjectivity false in
structure Certificate where
 rows : List ThresholdRow
 uniqueThreshold : Bool
 binaryThresholdIsHalfOne : Bool
 topologyScope : String
 analyticProofValueRequired : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Certificate.mk x0 x1 x2 x3 x4 = Certificate.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Certificate.mk x0 x1 x2 x3 x4 = Certificate.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def thresholdRow (m : Nat) : Except String ThresholdRow := do
 let threshold ← holdingThreshold (.integer (.ofNat m))
 let below := normalize (.ofNat (m-1)) (m+1) (Nat.zero_lt_succ m)
 let above := normalize (.ofNat m) (m+1) (Nat.zero_lt_succ m)
 pure ⟨m,threshold,below,above,
  ← retainedTransverseMultiplier (.integer (.ofNat m)) below,
  ← retainedTransverseMultiplier (.integer (.ofNat m)) threshold,
  ← retainedTransverseMultiplier (.integer (.ofNat m)) above,
  ← [below,threshold,above].mapM (stabilityClass (.integer (.ofNat m)))⟩
def criticalityCertificate : Except String Certificate := do
 let rows ← [2,3,5,7].mapM thresholdRow
 pure ⟨rows,
  rows.all (fun row => row.boundaryMultiplier==normalize 1 1 (by decide) && row.classes==["strict-expansion","neutral-boundary","strict-contraction"]),
  (← holdingThreshold (.integer 2))==normalize 1 2 (by decide),
  "normalized-drive-response-transverse-channel",false⟩
def certificateFacts : Except String Bool := do
 let c ← criticalityCertificate
 pure (c.uniqueThreshold && c.binaryThresholdIsHalfOne && !c.analyticProofValueRequired)
theorem originalComputedFacts : certificateFacts=.ok true := rfl
end SFT.Physics.CoupledMapCriticalityCertificate
