import SFT.Physics.FreePhase
namespace SFT.Physics.PotentialPhaseWitnesses
open FreePhase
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

def original := potentialPhaseEvolution (.fraction ⟨1,3,by decide,by decide⟩) (.fraction ⟨1,8,by decide,by decide⟩) (.fraction ⟨1,4,by decide,by decide⟩)
def compositionCheck : Bool := match original with
 | .error _ => false
 | .ok t => !t.2.2.2.blt (⟨17,24,by decide,by decide⟩ : Rat) && !(⟨17,24,by decide,by decide⟩ : Rat).blt t.2.2.2
def totalCheck : Bool := match original with
 | .error _ => false
 | .ok t => !t.2.2.1.blt (⟨3,8,by decide,by decide⟩ : Rat) && !(⟨3,8,by decide,by decide⟩ : Rat).blt t.2.2.1
def witnesses : List Witness := [⟨"composition","Sequential and joint evolution agree.",compositionCheck⟩,⟨"total","The retained exact energy sum is three-eighths.",totalCheck⟩]
theorem compositionCheckPassed : compositionCheck=true := by unfold compositionCheck original;rw [originalPotentialAssembly];rfl
theorem totalCheckPassed : totalCheck=true := by unfold totalCheck original;rw [originalPotentialAssembly];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (compositionCheck && totalCheck && true)=true
 rw [compositionCheckPassed,totalCheckPassed]
 rfl
end SFT.Physics.PotentialPhaseWitnesses
