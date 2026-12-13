import SFT.Physics.CubicAtomicSupport
namespace SFT.Physics.CubicAtomicSupportEntryWitnesses
open CubicAtomicSupport LeptonIntervals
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

def coordinationCheck : Bool := match cubicCoordination with
 | .error _ => false
 | .ok n => n == 6
def weightCheck : Bool := match cubicNeighbourWeight with
 | .error _ => false
 | .ok q => q == normalize 1 12 (by decide)
def balanceCheck : Bool := match cubicBalance with
 | .error _ => false
 | .ok q => q == normalize 1 2 (by decide)
def witnesses : List Witness := [⟨"coordination","Binary directions on three axes force six neighbours.",coordinationCheck⟩,⟨"neighbour-weight","Each complete neighbour receives one-twelfth.",weightCheck⟩,⟨"half-balance","All six neighbour weights recompose the half-One.",balanceCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.CubicAtomicSupportEntryWitnesses
