import SFT.Physics.MaxwellCurvature
namespace SFT.Physics.MaxwellSpatialEntryWitnesses
open MaxwellCurvature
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
def recordCheck : Bool := match maxwellClosure (.integer 3) with
 | .error _ => false
 | .ok x => x.dimension==3 && x.spatialCurvature==6 && x.temporalCurvature==2 && same x.totalRatio ⟨3,1,by decide,by decide⟩ && same x.speedSquare ⟨1,1,by decide,by decide⟩
def witnesses : List Witness := [⟨"three-space","Three-space curvatures and speed close exactly.",recordCheck⟩]
theorem recordCheckPassed : recordCheck=true := by unfold recordCheck;rw [spatialSource];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (recordCheck && true)=true
 rw [recordCheckPassed]
 rfl
end SFT.Physics.MaxwellSpatialEntryWitnesses
