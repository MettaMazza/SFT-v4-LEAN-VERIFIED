import SFT.Physics.MassRatioFamily
import SFT.Physics.SpinStatisticsCondensation
namespace SFT.Physics.ParticleModeReach
open GeneratorOperations LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Result where
 depth : Nat
 support : Nat
 light : Rat
 heavy : Rat
 heavyToLight : Nat
 subtractionReach : Nat
 identity : Bool

theorem Result.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Result.mk x0 x1 x2 x3 x4 x5 x6 = Result.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Result.mk x0 x1 x2 x3 x4 x5 x6 = Result.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def massRatioReach (depth : CountInput) : Except String Result := do
 let d ← SpinStatisticsCondensation.positiveWhole depth "mass family depth"
 let support := 2*3^d
 let light ← LeptonRatios.divide (wholeRatio 1) (wholeRatio support)
 let heavy ← LeptonRatios.divide (wholeRatio (support-1)) (wholeRatio support)
 let ratio ← LeptonRatios.divide heavy light
 pure ⟨d,support,light,heavy,support-1,support-1,ratio==wholeRatio (support-1)⟩
theorem originalEveryPositiveDepth (d : Nat) : massRatioReach (.integer (.ofNat (d+1)))=
 .ok ⟨d+1,MassRatioFamily.supportAt (d+1),
 natRatio 1 (MassRatioFamily.supportAt (d+1)) (MassRatioFamily.supportPositive _),
 natRatio (MassRatioFamily.supportAt (d+1)-1) (MassRatioFamily.supportAt (d+1)) (MassRatioFamily.supportPositive _),
 MassRatioFamily.supportAt (d+1)-1,MassRatioFamily.supportAt (d+1)-1,true⟩ := by
 unfold massRatioReach
 change (do
  let light ← LeptonRatios.divide (wholeRatio 1) (wholeRatio (MassRatioFamily.supportAt (d+1)))
  let heavy ← LeptonRatios.divide (wholeRatio (MassRatioFamily.supportAt (d+1)-1)) (wholeRatio (MassRatioFamily.supportAt (d+1)))
  let ratio ← LeptonRatios.divide heavy light
  pure (Result.mk (d+1) (MassRatioFamily.supportAt (d+1)) light heavy (MassRatioFamily.supportAt (d+1)-1) (MassRatioFamily.supportAt (d+1)-1) (ratio==wholeRatio (MassRatioFamily.supportAt (d+1)-1)))) = _
 rw [MassRatioFamily.wholeDivision _ _ (MassRatioFamily.supportPositive _)]
 dsimp only [Bind.bind,Except.bind]
 rw [MassRatioFamily.wholeDivision _ _ (MassRatioFamily.supportPositive _)]
 dsimp only [Bind.bind,Except.bind]
 rw [MassRatioFamily.allDepthRatio]
 dsimp only [Bind.bind,Except.bind]
 rw [ratEqualSelf]
 rfl
#print axioms massRatioReach
#print axioms originalEveryPositiveDepth
end SFT.Physics.ParticleModeReach
