import SFT.Physics.CriticalityUniversality
namespace SFT.Physics.CriticalityUniversalityWitnesses
open CriticalityUniversality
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

def witness0 : Bool := match theoremCertificate with | .error _ => false | .ok c => c.meanField
theorem witness0Passed : witness0=true := by
 unfold witness0
 rw [originalCertificate]
def witness1 : Bool := match theoremCertificate with | .error _ => false | .ok c => c.identities
theorem witness1Passed : witness1=true := by
 unfold witness1
 rw [originalCertificate]
def witness2 : Bool := match theoremCertificate with | .error _ => false | .ok c => c.cascade
theorem witness2Passed : witness2=true := by
 unfold witness2
 rw [originalCertificate]
def witness3 : Bool := match theoremCertificate with | .error _ => false | .ok c => c.classes
theorem witness3Passed : witness3=true := by
 unfold witness3
 rw [originalCertificate]
def witnesses : List Witness := [⟨"critical-powers","Every tested positive scale has the forced square, linear and cubic critical-power relations.",witness0⟩,⟨"scaling-identities","Widom, Rushbrooke and Fisher close with typed empty alpha and eta.",witness1⟩,⟨"cascade","Every tested three-space refinement closes the 2/3 and falling 5/3 power identities.",witness2⟩,⟨"class-census","The declared grammar has two distinct complete generated class keys.",witness3⟩]
end SFT.Physics.CriticalityUniversalityWitnesses
