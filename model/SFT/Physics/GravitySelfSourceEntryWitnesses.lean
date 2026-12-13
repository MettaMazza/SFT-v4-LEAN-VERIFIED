import SFT.Physics.GravitySelfSource
namespace SFT.Physics.GravitySelfSourceEntryWitnesses
open GravitySelfSource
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

def sourceCheck : Bool := match nonlinearGravity with
 | .error _ => false
 | .ok x => !x.selfSourceCorrection.blt ⟨1,72,by decide,by decide⟩ && !(⟨1,72,by decide,by decide⟩ : Rat).blt x.selfSourceCorrection
def witnesses : List Witness := [⟨"self-source","The complete exact nonlinear ledger closes.",sourceCheck⟩]
theorem sourceCheckPassed : sourceCheck=true := by unfold sourceCheck;rw [completeSourceRecord];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (sourceCheck && true)=true
 rw [sourceCheckPassed]
 rfl
end SFT.Physics.GravitySelfSourceEntryWitnesses
