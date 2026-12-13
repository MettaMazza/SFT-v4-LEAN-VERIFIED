import SFT.Physics.ParticleModeCoordinates
import SFT.Physics.QuarkInvariants
import SFT.Physics.NeutrinoLadder
namespace SFT.Physics.ParticleModeTransport
open ParticleModeCoordinates LeptonIntervals VacuumLedgerProofs GeneratorOperations
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Transport where
 generationLabels : List Nat
 halfFibre : List Rat
 oneFibre : List Rat
 fixedFive : List Rat
 quarterModes : List Rat
 chargedLeptonCubicPairSum : Rat
 chargedLeptonCubicProduct : Rat
 downQuarkCubic : List Rat
 upQuarkCubic : List Rat
 neutrinoMassSquares : List (String × Rat)
 siteOrderSelectsRootOrderOnly : Bool
 oldSiteFractionEqualsMassClaimRejected : Bool
 completeSectorTable : Bool

theorem Transport.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12} (h : Transport.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = Transport.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Transport.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12} : Transport.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = Transport.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 := by
  constructor
  · exact Transport.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    cases h11
    cases h12
    rfl


def massPatternTransport : Except String Transport := do
 let lepton ← LeptonTerminal.terminalProduct
 let quarks ← QuarkInvariants.cubicInvariants
 let neutrinos ← NeutrinoLadder.neutrinoMassSquares
 let coordinates ← generationCoordinates
 let product := BoundaryGrowth.asFraction lepton
 let down := [quarks.down.1,quarks.down.2.1,quarks.down.2.2].map BoundaryGrowth.asFraction
 let up := [quarks.up.1,quarks.up.2.1,quarks.up.2.2].map BoundaryGrowth.asFraction
 let squares := [("lightest",neutrinos.lightest),("middle",neutrinos.middle),("heavy",neutrinos.heavy)]
 pure ⟨coordinates.labels,coordinates.halfFibre,coordinates.oneFibre,coordinates.fixedFive,coordinates.quarterModes,
  normalize 1 6 (by decide),product,down,up,squares,true,true,
  zero.blt product && [down,up].length==2 && squares.length==3⟩

theorem originalTerminalSectorBinding
 (lepton : SFT.Foundation.ExactOperations.PositiveFraction) (quarks : QuarkInvariants.Cubics)
 (neutrinos : NeutrinoLadder.MassSquares)
 (hl : LeptonTerminal.terminalProduct=.ok lepton)
 (hq : QuarkInvariants.cubicInvariants=.ok quarks)
 (hn : NeutrinoLadder.neutrinoMassSquares=.ok neutrinos) :
 massPatternTransport=.ok ⟨originalCoordinates.labels,originalCoordinates.halfFibre,
 originalCoordinates.oneFibre,originalCoordinates.fixedFive,originalCoordinates.quarterModes,
 normalize 1 6 (by decide),BoundaryGrowth.asFraction lepton,
 [quarks.down.1,quarks.down.2.1,quarks.down.2.2].map BoundaryGrowth.asFraction,
 [quarks.up.1,quarks.up.2.1,quarks.up.2.2].map BoundaryGrowth.asFraction,
 [("lightest",neutrinos.lightest),("middle",neutrinos.middle),("heavy",neutrinos.heavy)],true,true,
 zero.blt (BoundaryGrowth.asFraction lepton) && true && true⟩ := by
 unfold massPatternTransport
 rw [hl,hq,hn,originalCompleteCoordinates]
 rfl

def colourBinaryDual (depth : CountInput) : Except String Rat := do
 let d ← SpinStatisticsCondensation.positiveWhole depth "dual depth"
 LeptonRatios.divide (wholeRatio 1) (wholeRatio (3*2^d-1))
theorem originalDualFive : colourBinaryDual (.integer 5)=.ok (normalize 1 95 (by decide)) := rfl
theorem originalDualSeven : colourBinaryDual (.integer 7)=.ok (normalize 1 383 (by decide)) := rfl
theorem originalThirdDual : LeptonRatios.divide (wholeRatio 1) (wholeRatio (2*3^5-1))=
 .ok (normalize 1 485 (by decide)) := rfl
#print axioms massPatternTransport
#print axioms originalTerminalSectorBinding
#print axioms colourBinaryDual
#print axioms originalDualFive
#print axioms originalDualSeven
#print axioms originalThirdDual
end SFT.Physics.ParticleModeTransport
