import SFT.Physics.VacuumBeat
namespace SFT.Physics.VacuumCycle
open VacuumBeat LeptonIntervals
set_option genInjectivity false in
structure Cycle where
 outward : Transfer
 restorationCost : Rat
 restoredVacuum : Rat
 residualWork : List Rat

theorem Cycle.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Cycle.mk x0 x1 x2 x3 = Cycle.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Cycle.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Cycle.mk x0 x1 x2 x3 = Cycle.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Cycle.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def completeReturnedCycle : Except String Cycle := do
 let outward ← asymmetricBeat
 let restoration := outward.localWork
 let restored := add outward.vacuumAfter restoration
 if !restored.blt outward.vacuumBefore && !outward.vacuumBefore.blt restored then
  .ok ⟨outward,restoration,restored,[]⟩
 else .error "the vacuum reservoir was not restored exactly"

theorem sourceAssembly : completeReturnedCycle=.ok
 ⟨⟨⟨1,2,by decide,by decide⟩,⟨1,3,by decide,by decide⟩,⟨1,6,by decide,by decide⟩⟩,
  ⟨1,6,by decide,by decide⟩,⟨1,2,by decide,by decide⟩,[]⟩ := by
 unfold completeReturnedCycle
 rw [VacuumBeat.sourceAssembly]
 rfl

theorem everyReturnedCycle (c : Cycle) (returned : completeReturnedCycle=.ok c) :
 c.restorationCost=c.outward.localWork ∧ c.restoredVacuum=c.outward.vacuumBefore ∧
 c.residualWork=[] ∧ c.restorationCost=(⟨1,6,by decide,by decide⟩ : Rat) ∧
 add c.outward.vacuumAfter c.restorationCost=c.restoredVacuum := by
 rw [sourceAssembly] at returned
 cases returned
 exact ⟨rfl,rfl,rfl,rfl,VacuumBeat.sourceRecomposition⟩
end SFT.Physics.VacuumCycle
