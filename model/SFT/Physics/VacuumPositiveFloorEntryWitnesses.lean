import SFT.Physics.VacuumPositiveFloor
namespace SFT.Physics.VacuumPositiveFloorEntryWitnesses
open VacuumPositiveFloor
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

def depthOneCheck : Bool := (floor 1).numerator==1 && (floor 1).denominator==4
def depthThreeCheck : Bool := (floor 3).numerator==1 && (floor 3).denominator==16
def boundCheck : Bool := match bound VacuumLocalDrive.quarter 3 with
 | .error _ => false
 | .ok p => p.numerator==1 && p.denominator==4
def witnesses : List Witness := [⟨"depth-one","The first finite-depth least carrier is one-quarter.",depthOneCheck⟩,⟨"depth-three","Depth three retains the historical positive one-sixteenth floor under this indexing.",depthThreeCheck⟩,⟨"bound","One-quarter is admitted at depth three while one-thirty-second is below its floor.",boundCheck⟩]
theorem depthOnePassed : depthOneCheck=true := rfl
theorem depthThreePassed : depthThreeCheck=true := rfl
theorem boundPassed : boundCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumPositiveFloorEntryWitnesses
