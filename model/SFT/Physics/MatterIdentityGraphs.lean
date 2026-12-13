import SFT.Physics.CKMFibres
import SFT.Physics.QuarkIsolation
namespace SFT.Physics.MatterIdentityGraphs
open LeptonIntervals VacuumLedgerProofs VacuumScaleProofs
set_option genInjectivity false in
structure CKMIdentity where
 s12Squared : String
 s23 : String
 s13Squared : String
 apexSquared : Rat
 phase : Rat

theorem CKMIdentity.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : CKMIdentity.mk x0 x1 x2 x3 x4 = CKMIdentity.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem CKMIdentity.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : CKMIdentity.mk x0 x1 x2 x3 x4 = CKMIdentity.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact CKMIdentity.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def ckmPhysicalIdentity : Except String CKMIdentity := do
 let b ← AlphaCovers.binaryCount
 let c ← FoldFirstReturn.generatorPeriod
 let apex ← LeptonRatios.divide (wholeRatio 1) (wholeRatio (b*c))
 let phaseBinary ← AlphaCovers.binaryCount
 let phase ← LeptonRatios.divide (wholeRatio 1) (wholeRatio phaseBinary)
 pure ⟨"down-light-mass/down-central-mass",
  "down-central-root/down-heavy-root positive-take up-central-root/up-heavy-root",
  "s12-squared times s23-squared over six-channel-support",apex,phase⟩

def originalCKM : CKMIdentity :=
 ⟨"down-light-mass/down-central-mass",
  "down-central-root/down-heavy-root positive-take up-central-root/up-heavy-root",
  "s12-squared times s23-squared over six-channel-support",
  ⟨1,6,by decide,by decide⟩,⟨1,2,by decide,by decide⟩⟩

theorem completeCKMIdentity : ckmPhysicalIdentity=.ok originalCKM := rfl

theorem apexSixChannelIdentity : multiply originalCKM.apexSquared (wholeRatio 6)=wholeRatio 1 := rfl

set_option genInjectivity false in
structure ProtonIdentity where
 leptonPolynomial : Rat × Rat × Rat
 protonShare : Rat
 ratioGraph : String

theorem ProtonIdentity.mk.inj {x0 x1 x2 y0 y1 y2} (h : ProtonIdentity.mk x0 x1 x2 = ProtonIdentity.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ProtonIdentity.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ProtonIdentity.mk x0 x1 x2 = ProtonIdentity.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ProtonIdentity.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def protonElectronIdentity : Except String ProtonIdentity := do
 let c ← FoldFirstReturn.generatorPeriod
 let share ← LeptonRatios.divide (wholeRatio 1) (wholeRatio c)
 pure ⟨(⟨1,1,by decide,by decide⟩,⟨1,6,by decide,by decide⟩,⟨1,485,by decide,by decide⟩),
  share,"one-third times positive-take(muon-mass,electron-mass) over their product"⟩

def originalProton : ProtonIdentity :=
 ⟨(⟨1,1,by decide,by decide⟩,⟨1,6,by decide,by decide⟩,⟨1,485,by decide,by decide⟩),
  ⟨1,3,by decide,by decide⟩,
  "one-third times positive-take(muon-mass,electron-mass) over their product"⟩

theorem completeProtonIdentity : protonElectronIdentity=.ok originalProton := rfl

theorem threeColourShare : multiply originalProton.protonShare (wholeRatio 3)=wholeRatio 1 := rfl
end SFT.Physics.MatterIdentityGraphs
