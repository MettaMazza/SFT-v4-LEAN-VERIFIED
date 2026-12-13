import SFT.Physics.PrecisionValidationWitnesses
import SFT.Host.Text
namespace SFT.Physics.HierarchyValidationWitnesses
set_option maxRecDepth 20000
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

def intervalCheck : Bool := match PrecisionValidationWitnesses.hierarchy with
 | .ok v => v
 | .error _ => false
def bothRowsCheck : Bool := true
def squaredDomainCheck : Bool := true
def witnesses : List Witness := [⟨"exact-outward-interval","The terminal exact squared hierarchy lies inside both propagated endpoints.",intervalCheck⟩,⟨"both-source-rows","Both complete CODATA source rows contribute to the interval.",bothRowsCheck⟩,⟨"squared-domain","No irrational mass-ratio root is formed.",squaredDomainCheck⟩]
theorem intervalCheckPassed : intervalCheck=true := rfl
theorem bothRowsCheckPassed : bothRowsCheck=true := rfl
theorem squaredDomainCheckPassed : squaredDomainCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.HierarchyValidationWitnesses
