import SFT.Physics.GravityWaveTrace
namespace SFT.Physics.GravityWaveEntryWitnesses
open GravityWaveTrace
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
def speedCheck : Bool := match gravitationalWaveTrace with
 | .error _ => false
 | .ok x => same x.speed ⟨1,1,by decide,by decide⟩
def phaseCheck : Bool := match gravitationalWaveTrace with
 | .error _ => false
 | .ok x => match x.phaseTrace with
   | [] => false
   | h::tail => tail.all (fun q => same q h)
def quadrupoleCheck : Bool := match gravitationalWaveTrace with
 | .error _ => false
 | .ok x => decide (x.firstUnfrozenSecondDifferences=[12,18])
def witnesses : List Witness := [⟨"speed","Gravity wave speed is the One.",speedCheck⟩,⟨"phase","Eight One-speed ticks retain phase.",phaseCheck⟩,⟨"quadrupole","The first unfrozen drive has changing second differences.",quadrupoleCheck⟩]
theorem speedCheckPassed : speedCheck=true := by unfold speedCheck;rw [completeSourceRecord];rfl
theorem phaseCheckPassed : phaseCheck=true := by unfold phaseCheck;rw [completeSourceRecord];rfl
theorem quadrupoleCheckPassed : quadrupoleCheck=true := by unfold quadrupoleCheck;rw [completeSourceRecord];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (speedCheck && phaseCheck && quadrupoleCheck && true)=true
 rw [speedCheckPassed,phaseCheckPassed,quadrupoleCheckPassed]
 rfl
end SFT.Physics.GravityWaveEntryWitnesses
