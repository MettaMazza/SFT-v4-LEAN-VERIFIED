import SFT.Physics.CriticalityUniversality
namespace SFT.Physics.CriticalObservationWitnesses
open CriticalityUniversality
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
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

def formalMeanfield : Bool := match theoremCertificate with | .error _ => false | .ok c => c.meanField
def formalIdentities : Bool := match theoremCertificate with | .error _ => false | .ok c => c.identities
def formalCascade : Bool := match theoremCertificate with | .error _ => false | .ok c => c.cascade
def formalClasses : Bool := match theoremCertificate with | .error _ => false | .ok c => c.classes
def witnesses : List Witness := [⟨"critical-powers","The complete exact critical perfect-power census is closed.",formalMeanfield⟩,⟨"identities","All exact critical scaling identities are closed.",formalIdentities⟩,⟨"cascade","The complete cube/square/fifth-power cascade census is closed.",formalCascade⟩,⟨"classes","The declared generated universality classes are distinct and complete.",formalClasses⟩]
theorem formalMeanfieldPassed : formalMeanfield=true := by decide +kernel
theorem formalIdentitiesPassed : formalIdentities=true := by decide +kernel
theorem formalCascadePassed : formalCascade=true := by decide +kernel
theorem formalClassesPassed : formalClasses=true := by decide +kernel
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 unfold witnesses
 change (formalMeanfield && (formalIdentities && (formalCascade && (formalClasses && true)))) = true
 rw [formalMeanfieldPassed,formalIdentitiesPassed,formalCascadePassed,formalClassesPassed]
 rfl
end SFT.Physics.CriticalObservationWitnesses
