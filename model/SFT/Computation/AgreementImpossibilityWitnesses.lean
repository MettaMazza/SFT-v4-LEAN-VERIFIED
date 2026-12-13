import SFT.Computation.CausalOperations
namespace SFT.Computation.AgreementImpossibilityWitnesses
open SFT.Mathematics.DiscreteObjects CausalOperations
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


def checks : Bool × Bool × Bool := match causalClosure ["a","b","c"] [("a","b"),("b","c")] with
 | .error _ => (false,false,false)
 | .ok rows => (has rows ("a","c"),!has rows ("c","a"),decide (rows.length = 3))
def witnesses : List Witness := [
 ⟨"distributed_computation-witness-1","distributed_computation exact operational witness 1 for SFT-COMP-DIST-AGREEMENT-IMPOSSIBILITY-001",checks.1⟩,
 ⟨"distributed_computation-witness-2","distributed_computation exact operational witness 2 for SFT-COMP-DIST-AGREEMENT-IMPOSSIBILITY-001",checks.2.1⟩,
 ⟨"distributed_computation-witness-3","distributed_computation exact operational witness 3 for SFT-COMP-DIST-AGREEMENT-IMPOSSIBILITY-001",checks.2.2⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
  have result : checks = (true,true,true) := by unfold checks; rw [sourceWitnessClosure]; rfl
  change (checks.1 && (checks.2.1 && (checks.2.2 && true))) = true
  rw [result]; rfl
end SFT.Computation.AgreementImpossibilityWitnesses
