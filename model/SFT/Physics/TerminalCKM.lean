import SFT.Physics.QuarkDressing
namespace SFT.Physics.TerminalCKM
open LeptonIntervals VacuumLedgerProofs
def slopeContribution : Except String Rat := do
 let inverse ← AlphaRatio.inverseFineStructure none
 let inverseAlpha := BoundaryGrowth.asFraction inverse
 let alpha ← LeptonRatios.divide (wholeRatio 1) inverseAlpha
 let factors ← QuarkDressing.quarkDressingFactors
 let colour ← FoldFirstReturn.generatorPeriod
 let contribution ← LeptonRatios.divide (multiply alpha factors.upperUpRetention) (wholeRatio colour)
 let direct ← LeptonRatios.divide (wholeRatio 1) (multiply (wholeRatio colour) (add inverseAlpha (wholeRatio 7)))
 if !(contribution == direct) then throw "terminal CKM contribution routes disagree"
 pure contribution
set_option genInjectivity false in
structure Result where
 leadingS23 : String
 terminalContribution : Rat
 terminalS23 : String
 s12Squared : String
 s13Squared : String
 phase : Rat

theorem Result.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Result.mk x0 x1 x2 x3 x4 x5 = Result.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Result.mk x0 x1 x2 x3 x4 x5 = Result.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def terminalCKMRelation : Except String Result := do
 let contribution ← slopeContribution
 pure ⟨"positive-difference-of-down-and-up-central-to-heavy-root-slopes",contribution,
 "leading-s23-plus-terminal-contribution","unchanged-down-light-to-central-mass-ratio",
 "s12-squared-times-terminal-s23-squared-over-six-channel-support",normalize 1 2 (by decide)⟩
def originalContribution : Rat := normalize 3676744786 1588750826913 (by decide)
theorem exactContribution : slopeContribution=.ok originalContribution := rfl
def originalRecord : Result := ⟨"positive-difference-of-down-and-up-central-to-heavy-root-slopes",originalContribution,
 "leading-s23-plus-terminal-contribution","unchanged-down-light-to-central-mass-ratio",
 "s12-squared-times-terminal-s23-squared-over-six-channel-support",normalize 1 2 (by decide)⟩
theorem completeSourceRecord : terminalCKMRelation=.ok originalRecord := rfl
theorem contributionPositive : (normalize 1 (10^9) (by decide)).blt originalContribution=true := rfl
end SFT.Physics.TerminalCKM
