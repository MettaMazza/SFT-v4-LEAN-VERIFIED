import SFT.Physics.CosmoSpatialFlatness
import SFT.Physics.LeptonDecimal
namespace SFT.Physics.CosmoSpatialFlatnessIntervals
set_option genInjectivity false in
structure CurvatureRecord where
 sourceId : String
 orientation : String
 confidence : String
 combination : String
 equation : String
 centralMagnitude : String
 uncertaintyMagnitude : String

theorem CurvatureRecord.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : CurvatureRecord.mk x0 x1 x2 x3 x4 x5 x6 = CurvatureRecord.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem CurvatureRecord.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : CurvatureRecord.mk x0 x1 x2 x3 x4 x5 x6 = CurvatureRecord.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact CurvatureRecord.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def containsAbsence (record : CurvatureRecord) : Except String Bool := do
 if !SFT.Host.Text.equal record.sourceId "PLANCK-2018-VI-CURVATURE-47B" ||
    !SFT.Host.Text.equal record.orientation "positive" ||
    !SFT.Host.Text.equal record.confidence "68 percent" ||
    !SFT.Host.Text.equal record.combination "Planck TT,TE,EE+lowE+lensing+BAO" ||
    !SFT.Host.Text.equal record.equation "47b" then
   .error "Planck curvature record identity or boundary changed"
 else do
  let central ← LeptonDecimal.exactDecimal record.centralMagnitude
  let uncertainty ← LeptonDecimal.exactDecimal record.uncertaintyMagnitude
  .ok (!(uncertainty.blt central))

def source : CurvatureRecord := ⟨"PLANCK-2018-VI-CURVATURE-47B","positive","68 percent",
 "Planck TT,TE,EE+lowE+lensing+BAO","47b","0.0007","0.0019"⟩
def witnessCheck : Except String Bool := containsAbsence source
set_option maxRecDepth 20000 in
theorem completeIntervalContainsAbsence : witnessCheck=.ok true := rfl
end SFT.Physics.CosmoSpatialFlatnessIntervals
