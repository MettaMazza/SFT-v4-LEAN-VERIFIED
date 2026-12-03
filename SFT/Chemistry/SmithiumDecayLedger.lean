import SFT.Chemistry.SmithiumSynthesisConservation
import SFT.Physics.RadioactiveDecay
namespace SFT.Chemistry.SmithiumDecayLedger
open SmithiumSynthesisConservation
structure Coordinate where
 proton : Nat
 neutron : Nat
 mass : Nat
 deriving BEq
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
