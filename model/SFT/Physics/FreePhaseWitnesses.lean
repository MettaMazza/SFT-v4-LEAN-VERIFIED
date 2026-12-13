import SFT.Physics.FreePhase
namespace SFT.Physics.FreePhaseWitnesses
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

def original := freeParticlePhase (.fraction ⟨1,3,by decide,by decide⟩) (.fraction ⟨1,4,by decide,by decide⟩)
def dispersionCheck : Bool := match original with
 | .error _ => false
 | .ok t => !t.dispersion.blt (⟨1,2,by decide,by decide⟩ : Rat) && !(⟨1,2,by decide,by decide⟩ : Rat).blt t.dispersion
def routeCheck : Bool := match original with
 | .error _ => false
 | .ok t => !t.phaseAfter.blt (⟨5,6,by decide,by decide⟩ : Rat) && !(⟨5,6,by decide,by decide⟩ : Rat).blt t.phaseAfter
def witnesses : List Witness := [⟨"dispersion","Quarter momentum Folds to half-One dispersion.",dispersionCheck⟩,⟨"route-equality","Fold and two-step routes end at five-sixths.",routeCheck⟩]
theorem dispersionCheckPassed : dispersionCheck=true := by unfold dispersionCheck original;rw [originalAssembly];rfl
theorem routeCheckPassed : routeCheck=true := by unfold routeCheck original;rw [originalAssembly];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (dispersionCheck && routeCheck && true)=true
 rw [dispersionCheckPassed,routeCheckPassed]
 rfl
end SFT.Physics.FreePhaseWitnesses
