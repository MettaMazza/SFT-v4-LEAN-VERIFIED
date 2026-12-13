import SFT.Physics.MatterIdentityGraphs
namespace SFT.Physics.MagneticAnomaly
open LeptonIntervals VacuumLedgerProofs VacuumScaleProofs
set_option genInjectivity false in
structure Result where
 bareG : Nat
 terminalAlpha : Rat
 phaseNormalizedLeadingAnomaly : Rat
 massSensitivityGraph : String
 physicalTurnTranslation : String

theorem Result.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Result.mk x0 x1 x2 x3 x4 = Result.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Result.mk x0 x1 x2 x3 x4 = Result.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def magneticAnomalyStructure : Except String Result := do
 let inverse ← AlphaRatio.inverseFineStructure none
 let inverseRat := natRatio inverse.numerator inverse.denominator (Nat.pos_of_ne_zero inverse.denominatorNonzero)
 let alpha ← LeptonRatios.divide (wholeRatio 1) inverseRat
 let b ← AlphaCovers.binaryCount
 let normalized ← LeptonRatios.divide alpha (wholeRatio b)
 let lepton ← MatterIdentityGraphs.protonElectronIdentity
 let _polynomial := lepton.leptonPolynomial
 let bare ← AlphaCovers.binaryCount
 pure ⟨bare,alpha,normalized,"muon-to-electron mass ratio squared","post-seal-only"⟩

def originalRecord : Result :=
 ⟨2,⟨3676744786,503846395469,by decide,by decide⟩,
  ⟨1838372393,503846395469,by decide,by decide⟩,
  "muon-to-electron mass ratio squared","post-seal-only"⟩

theorem completeSourceRecord : magneticAnomalyStructure=.ok originalRecord := rfl

theorem binaryLeadingReassemblesAlpha : multiply (wholeRatio originalRecord.bareG)
 originalRecord.phaseNormalizedLeadingAnomaly=originalRecord.terminalAlpha := rfl
theorem strictlyPositiveLeading : zero.blt originalRecord.phaseNormalizedLeadingAnomaly=true := rfl
end SFT.Physics.MagneticAnomaly
