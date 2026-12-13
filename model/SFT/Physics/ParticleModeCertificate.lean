import SFT.Physics.ParticleModePlacement
import SFT.Physics.ParticleModeTransport
namespace SFT.Physics.ParticleModeCertificate
open ParticleModeFibres ParticleModeCoordinates ParticleModeCover ParticleModePlacement ParticleModeTransport
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 1000000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 fibres : Bool
 coordinates : Bool
 cover : Bool
 placement : Bool
 mass : Bool
 dual : Bool
 reach : Bool
 transition : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Certificate.mk.inj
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


def generatedTraces (volume : Nat) : List SFT.Host.Canonical.Value :=
 (List.range volume).map (fun i=>.text (SFT.Host.Text.append "generated-trace-"
  (SFT.Host.Canonical.render (.integer (.ofNat (i+1))))))
def theoremCertificate : Except String Certificate := do
 let fibres ← mFoldTheoremCertificate (.integer 12)
 let coordinates ← generationCoordinates
 let volume := 3^3
 let binaryCover ← leastCoverDepth (.integer 2) (.integer (.ofNat volume))
 let colourCover ← leastCoverDepth (.integer 3) (.integer (.ofNat volume))
 let placement ← placeRecurrentParticleModes (generatedTraces volume)
 let mass ← massPatternTransport
 let dual5 ← colourBinaryDual (.integer 5)
 let dual7 ← colourBinaryDual (.integer 7)
 let third ← LeptonRatios.divide (wholeRatio 1) (wholeRatio (2*3^5-1))
 let reach ← (List.range 6).mapM (fun i=>ParticleModeReach.massRatioReach (.integer (.ofNat (i+1))))
 let transition ← transitionModeCertificate
 pure ⟨fibres.allFibresComplete && fibres.fixedModeFormula,
  coordinates.allThree && coordinates.orderIsomorphic && !coordinates.coordinatesAreMassValues,
  binaryCover.minimal && binaryCover.depth==5 && colourCover.minimal && colourCover.depth==3,
  placement.complete && placement.injective && placement.internalDepthNotSpatialDimension,
  mass.completeSectorTable && mass.oldSiteFractionEqualsMassClaimRejected,
  dual5==normalize 1 95 (by decide) && dual7==normalize 1 383 (by decide) && third==normalize 1 485 (by decide),
  reach.all ParticleModeReach.Result.identity,transition.complete && !transition.universalObservedMixingRates⟩
theorem originalCompleteCertificate : theoremCertificate=.ok ⟨true,true,true,true,true,true,true,true⟩ := rfl
#print axioms theoremCertificate
#print axioms originalCompleteCertificate
end SFT.Physics.ParticleModeCertificate
