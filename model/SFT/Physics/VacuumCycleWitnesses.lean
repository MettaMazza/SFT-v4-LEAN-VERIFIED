import SFT.Physics.VacuumCycle
namespace SFT.Physics.VacuumCycleWitnesses
open VacuumCycle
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

def costCheck : Bool := match completeReturnedCycle with
 | .error _ => false
 | .ok t => !t.restorationCost.blt (⟨1,6,by decide,by decide⟩ : Rat) && !(⟨1,6,by decide,by decide⟩ : Rat).blt t.restorationCost
def returnCheck : Bool := match completeReturnedCycle with
 | .error _ => false
 | .ok t => !t.restoredVacuum.blt (⟨1,2,by decide,by decide⟩ : Rat) && !(⟨1,2,by decide,by decide⟩ : Rat).blt t.restoredVacuum
def emptyCheck : Bool := match completeReturnedCycle with
 | .error _ => false
 | .ok t => t.residualWork.isEmpty
def witnesses : List Witness := [⟨"restoration-cost","The restoration cost equals the outward work carrier exactly.",costCheck⟩,⟨"vacuum-return","The vacuum carrier returns to its exact initial half-One state.",returnCheck⟩,⟨"empty-residual","No numerical zero is emitted; exhausted work is the empty structural record.",emptyCheck⟩]
theorem costCheckPassed : costCheck=true := by unfold costCheck;rw [sourceAssembly];rfl
theorem returnCheckPassed : returnCheck=true := by unfold returnCheck;rw [sourceAssembly];rfl
theorem emptyCheckPassed : emptyCheck=true := by unfold emptyCheck;rw [sourceAssembly];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (costCheck && returnCheck && emptyCheck && true)=true
 rw [costCheckPassed,returnCheckPassed,emptyCheckPassed]
 rfl
end SFT.Physics.VacuumCycleWitnesses
