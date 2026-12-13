import SFT.Physics.CoulombGauss
namespace SFT.Physics.CoulombWitnesses
open CoulombGauss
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

def same (a b : Rat) : Bool := !a.blt b && !b.blt a
def innerCheck : Bool := match coulombGaussClosure sourceEighth (.fraction innerRadius) with
 | .error _ => false
 | .ok x => same (BoundaryGrowth.asFraction x.flux) sourceEighth && same x.retainedPotential ⟨1,2,by decide,by decide⟩
def outerCheck : Bool := match coulombGaussClosure sourceEighth (.fraction outerRadius) with
 | .error _ => false
 | .ok x => same (BoundaryGrowth.asFraction x.flux) sourceEighth && same x.retainedPotential ⟨3,4,by decide,by decide⟩
def witnesses : List Witness := [⟨"inner","The inner shell reconstructs source and half-One potential.",innerCheck⟩,⟨"outer","The outer shell reconstructs source and three-quarter potential.",outerCheck⟩]
theorem innerCheckPassed : innerCheck=true := by unfold innerCheck;rw [innerSourceRecord];rfl
theorem outerCheckPassed : outerCheck=true := by unfold outerCheck;rw [outerSourceRecord];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (innerCheck && outerCheck && true)=true
 rw [innerCheckPassed,outerCheckPassed]
 rfl
end SFT.Physics.CoulombWitnesses
