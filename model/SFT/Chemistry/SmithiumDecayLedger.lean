import SFT.Chemistry.SmithiumSynthesisConservation
import SFT.Physics.RadioactiveDecay
namespace SFT.Chemistry.SmithiumDecayLedger
open SmithiumSynthesisConservation
set_option genInjectivity false in
structure Coordinate where
 proton : Nat
 neutron : Nat
 mass : Nat
 deriving BEq

theorem Coordinate.mk.inj {x0 x1 x2 y0 y1 y2} (h : Coordinate.mk x0 x1 x2 = Coordinate.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Coordinate.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Coordinate.mk x0 x1 x2 = Coordinate.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Coordinate.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure Ledger where
 gamma : Coordinate
 gammaEmitted : String
 alphaDaughter : Coordinate
 alphaEmitted : Coordinate
 betaMinus : Coordinate
 betaMinusConversion : String
 betaPlusOrCapture : Coordinate
 betaPlusConversion : String
 labelledFissionPartitions : List Partition

theorem Ledger.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Ledger.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Ledger.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Ledger.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Ledger.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


def decayChannelLedger : Ledger :=
 ⟨⟨protonCount,neutronCount,massCount⟩,"one-photon-record",
  ⟨124,182,306⟩,⟨2,2,4⟩,
  ⟨127,183,massCount⟩,"one-neutron-to-one-proton",
  ⟨125,185,massCount⟩,"one-proton-to-one-neutron",
  positiveEntrancePartitions⟩

theorem gammaRetainsCoordinate :
 decayChannelLedger.gamma = ⟨protonCount,neutronCount,massCount⟩ := rfl
theorem gammaRetainsPhoton : decayChannelLedger.gammaEmitted = "one-photon-record" := rfl
theorem alphaExactLedger :
 (decayChannelLedger.alphaDaughter,decayChannelLedger.alphaEmitted) =
 (⟨124,182,306⟩,⟨2,2,4⟩) := rfl
theorem alphaConserves :
 decayChannelLedger.alphaDaughter.proton + decayChannelLedger.alphaEmitted.proton = protonCount ∧
 decayChannelLedger.alphaDaughter.neutron + decayChannelLedger.alphaEmitted.neutron = neutronCount ∧
 decayChannelLedger.alphaDaughter.mass + decayChannelLedger.alphaEmitted.mass = massCount := ⟨rfl,rfl,rfl⟩
theorem alphaEmissionFromPredecessor :
 SFT.Physics.RadioactiveDecay.alphaRepresentative =
 .ok ⟨decayChannelLedger.alphaEmitted.mass,decayChannelLedger.alphaEmitted.proton,
 SFT.Physics.RadioactiveDecay.release.name⟩ := SFT.Physics.RadioactiveDecay.originalAlpha

theorem betaMinusConversion :
 decayChannelLedger.betaMinus.proton = protonCount+1 ∧
 decayChannelLedger.betaMinus.neutron+1 = neutronCount ∧
 decayChannelLedger.betaMinus.proton+decayChannelLedger.betaMinus.neutron = massCount ∧
 decayChannelLedger.betaMinus.mass = massCount := ⟨rfl,rfl,rfl,rfl⟩
theorem betaPlusConversion :
 decayChannelLedger.betaPlusOrCapture.proton+1 = protonCount ∧
 decayChannelLedger.betaPlusOrCapture.neutron = neutronCount+1 ∧
 decayChannelLedger.betaPlusOrCapture.proton+decayChannelLedger.betaPlusOrCapture.neutron = massCount ∧
 decayChannelLedger.betaPlusOrCapture.mass = massCount := ⟨rfl,rfl,rfl,rfl⟩
theorem betaDirectionsRetained :
 decayChannelLedger.betaMinusConversion = "one-neutron-to-one-proton" ∧
 decayChannelLedger.betaPlusConversion = "one-proton-to-one-neutron" := ⟨rfl,rfl⟩
theorem completeFissionReused : decayChannelLedger.labelledFissionPartitions = positiveEntrancePartitions := rfl
theorem fissionCount : decayChannelLedger.labelledFissionPartitions.length = 22875 := exactCardinality
theorem everyFissionConserves (p : Partition) (h : p ∈ decayChannelLedger.labelledFissionPartitions) :
 p.1+p.2.2.1 = protonCount ∧ p.2.1+p.2.2.2 = neutronCount ∧
 (p.1+p.2.2.1)+(p.2.1+p.2.2.2) = massCount := allGeneratedConserve p h
end SFT.Chemistry.SmithiumDecayLedger
