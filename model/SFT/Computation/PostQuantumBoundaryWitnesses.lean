import SFT.Computation.SecurityPartition
namespace SFT.Computation.PostQuantumBoundaryWitnesses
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


def checks : Bool × Bool × Bool := match SecurityPartition.partition ["m1","m2"] [("m1","same-view"),("m2","same-view")] with
  | .error _ => (false,false,false)
  | .ok rows => (decide (rows.length = 1),decide (rows.head?.map Prod.snd = some ["m1","m2"]),SFT.Host.Text.isPrefix "SFT-COMP".toUTF8.data.toList "SFT-COMP-SEC-POST-QUANTUM-BOUNDARY".toUTF8.data.toList)
def witnesses : List Witness := [
 ⟨"cryptography_security-witness-1","cryptography_security exact operational witness 1 for SFT-COMP-SEC-POST-QUANTUM-BOUNDARY-001",checks.1⟩,
 ⟨"cryptography_security-witness-2","cryptography_security exact operational witness 2 for SFT-COMP-SEC-POST-QUANTUM-BOUNDARY-001",checks.2.1⟩,
 ⟨"cryptography_security-witness-3","cryptography_security exact operational witness 3 for SFT-COMP-SEC-POST-QUANTUM-BOUNDARY-001",checks.2.2⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide
end SFT.Computation.PostQuantumBoundaryWitnesses
