import SFT.Physics.VacuumBeat
namespace SFT.Physics.VacuumBeatWitnesses
open VacuumBeat LeptonIntervals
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

def workCheck : Bool := match asymmetricBeat with
 | .error _ => false
 | .ok t => !t.localWork.blt (⟨1,6,by decide,by decide⟩ : Rat) && !(⟨1,6,by decide,by decide⟩ : Rat).blt t.localWork
def retainedCheck : Bool := match asymmetricBeat with
 | .error _ => false
 | .ok t => !t.vacuumAfter.blt (⟨1,3,by decide,by decide⟩ : Rat) && !(⟨1,3,by decide,by decide⟩ : Rat).blt t.vacuumAfter
def conservationCheck : Bool := match asymmetricBeat with
 | .error _ => false
 | .ok t => !(add t.vacuumAfter t.localWork).blt t.vacuumBefore && !t.vacuumBefore.blt (add t.vacuumAfter t.localWork)
def witnesses : List Witness := [⟨"positive-work","The asymmetric beat produces a strict positive work carrier.",workCheck⟩,⟨"retained-vacuum","The outward transfer retains the generator-three unit in the reservoir.",retainedCheck⟩,⟨"outward-conservation","Reservoir and work reconstruct the initial vacuum carrier.",conservationCheck⟩]
theorem workCheckPassed : workCheck=true := by unfold workCheck;rw [sourceAssembly];rfl
theorem retainedCheckPassed : retainedCheck=true := by unfold retainedCheck;rw [sourceAssembly];rfl
theorem conservationCheckPassed : conservationCheck=true := by unfold conservationCheck;rw [sourceAssembly];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (workCheck && retainedCheck && conservationCheck && true)=true
 rw [workCheckPassed,retainedCheckPassed,conservationCheckPassed]
 rfl
end SFT.Physics.VacuumBeatWitnesses
