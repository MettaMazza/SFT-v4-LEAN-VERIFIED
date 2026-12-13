import SFT.Physics.DiracG
namespace SFT.Physics.DiracWitnesses
open DiracG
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


def bareCheck : Bool := match factor with
 | .error _ => false
 | .ok n => n==2

def binaryCheck : Bool := match factor with
 | .error _ => false
 | .ok n => match AlphaCovers.binaryCount with
  | .error _ => false
  | .ok b => n==b

theorem barePass : bareCheck=true := by unfold bareCheck;rw [sourceAssembly];rfl
theorem binaryPass : binaryCheck=true := by unfold binaryCheck;rw [sourceAssembly,AlphaCovers.binaryCountTwo];rfl
def witnesses : List Witness := [⟨"bare-g","The exact reciprocal of the half-One is two.",bareCheck⟩,⟨"binary-lock","The bare value equals the independently generated binary count.",binaryCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (bareCheck && (binaryCheck && true))=true
 rw [barePass,binaryPass];rfl
end SFT.Physics.DiracWitnesses
