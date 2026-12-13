import SFT.Physics.SpacetimeAdmissibility
namespace SFT.Physics.TimelikeEntryWitnesses
open SpacetimeAdmissibility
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

def cycleCheck : Bool := closedTimelikeAdmissible ["state","proof"] ["state","proof"] true
def paradoxCheck : Bool := !closedTimelikeAdmissible ["state","proof"] ["changed-state","proof"] true
def traceCheck : Bool := !closedTimelikeAdmissible ["state","proof"] ["state","proof"] false
def witnesses : List Witness := [⟨"cycle","An exact complete-state recurrence passes.",cycleCheck⟩,⟨"paradox","A changed self-ancestor record fails.",paradoxCheck⟩,⟨"missing-trace","An unrecorded cycle fails.",traceCheck⟩]
theorem cycleCheckPassed : cycleCheck=true := rfl
theorem paradoxCheckPassed : paradoxCheck=true := rfl
theorem traceCheckPassed : traceCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (cycleCheck && paradoxCheck && traceCheck && true)=true
 rw [cycleCheckPassed,paradoxCheckPassed,traceCheckPassed]
 rfl
end SFT.Physics.TimelikeEntryWitnesses
