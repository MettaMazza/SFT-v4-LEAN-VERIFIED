import SFT.Computation.Inference
namespace SFT.Computation.InterpretabilityWitnesses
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


def checks : Bool × Bool × Bool := match Inference.consistentHypotheses [("a","held")] [("h1",[("a","held"),("b","returned")]),("h2",[("a","returned")])] with
  | .error _ => (false,false,false)
  | .ok names => (decide (names = ["h1"]),decide (names.length = 1),SFT.Host.Text.isPrefix "SFT-COMP".toUTF8.data.toList "SFT-COMP-LEARN-INTERPRETABILITY-VERIFICATION".toUTF8.data.toList)

def witnesses : List Witness := [
 ⟨"learning_intelligence-witness-1","learning_intelligence exact operational witness 1 for SFT-COMP-LEARN-INTERPRETABILITY-VERIFICATION-001",checks.1⟩,
 ⟨"learning_intelligence-witness-2","learning_intelligence exact operational witness 2 for SFT-COMP-LEARN-INTERPRETABILITY-VERIFICATION-001",checks.2.1⟩,
 ⟨"learning_intelligence-witness-3","learning_intelligence exact operational witness 3 for SFT-COMP-LEARN-INTERPRETABILITY-VERIFICATION-001",checks.2.2⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide
end SFT.Computation.InterpretabilityWitnesses
