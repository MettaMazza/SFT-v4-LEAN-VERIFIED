import SFT.Physics.MagneticAnomaly
namespace SFT.Physics.MagneticAnomalyEntryWitnesses
open MagneticAnomaly
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def leadingCheck : Bool := match magneticAnomalyStructure with
 | .error _ => false
 | .ok f => decide (f.phaseNormalizedLeadingAnomaly=originalRecord.phaseNormalizedLeadingAnomaly)
def bareCheck : Bool := match magneticAnomalyStructure with
 | .error _ => false
 | .ok f => decide (f.bareG=2)
def witnesses : List Witness := [⟨"leading","The leading normalized anomaly is an exact positive terminal-alpha part.",leadingCheck⟩,⟨"bare","Bare g remains the generated binary count.",bareCheck⟩]
theorem leadingCheckPassed : leadingCheck=true := rfl
theorem bareCheckPassed : bareCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.MagneticAnomalyEntryWitnesses
