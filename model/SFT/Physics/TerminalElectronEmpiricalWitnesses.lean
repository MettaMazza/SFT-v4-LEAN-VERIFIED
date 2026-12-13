import SFT.Physics.TerminalAnomalyMeasurement
namespace SFT.Physics.TerminalElectronEmpiricalWitnesses
open TerminalAnomalyMeasurement
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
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

def witnesses : List Witness := [⟨"target-free-exact-prediction","The electron prediction is an exact positive fraction before source release.",electronCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (electronCheck && true)=true
 rw [electronCheckPassed]
 rfl
end SFT.Physics.TerminalElectronEmpiricalWitnesses
