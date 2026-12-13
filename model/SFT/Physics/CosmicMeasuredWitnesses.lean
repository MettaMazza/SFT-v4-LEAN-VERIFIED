import SFT.Physics.CosmicComponentTransport
namespace SFT.Physics.CosmicMeasuredWitnesses
open CosmicComponentTransport LeptonIntervals
set_option maxRecDepth 20000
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

def formalEquality : Bool := match matterVacuumEqualityCube with | .error _ => false | .ok q => q == normalize 11 5 (by decide)
def formalOnset : Bool := match accelerationOnsetCube with | .error _ => false | .ok q => q == normalize 22 5 (by decide)
def formalAcceleration : Bool := match presentAccelerationMagnitude with | .error _ => false | .ok q => q == normalize 17 32 (by decide)
def witnesses : List Witness := [⟨"equality-exact","Matter-vacuum equality is exactly 11/5.",formalEquality⟩,⟨"onset-exact","Acceleration onset is exactly 22/5.",formalOnset⟩,⟨"acceleration-exact","Present acceleration magnitude is exactly 17/32.",formalAcceleration⟩]
theorem formalEqualityPassed : formalEquality=true := rfl
theorem formalOnsetPassed : formalOnset=true := rfl
theorem formalAccelerationPassed : formalAcceleration=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.CosmicMeasuredWitnesses
