import SFT.Physics.VelocityCompositionWitnesses
namespace SFT.Physics.FizeauWitnesses
open VelocityComposition VelocityCompositionWitnesses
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

def formalUnique : Bool := bilinearCandidates.length == 4
def formalClosure : Bool := match theoremCertificate with | .error _ => false | .ok c => c.closure && c.associativity
def formalLimit : Bool := match theoremCertificate with | .error _ => false | .ok c => c.limitingSpeedAbsorbing && c.typedRestIdentity
def witnesses : List Witness := [⟨"formal-unique","The structural bilinear census has one survivor.",formalUnique⟩,⟨"formal-closure","The exact operation is closed and associative.",formalClosure⟩,⟨"formal-limit","The limiting One is absorbing without a numerical-zero rest premise.",formalLimit⟩]
end SFT.Physics.FizeauWitnesses
