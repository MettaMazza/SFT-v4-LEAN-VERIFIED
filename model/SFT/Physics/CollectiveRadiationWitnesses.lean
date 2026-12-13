import SFT.Physics.CollectiveRadiationCertificate
namespace SFT.Physics.CollectiveRadiationWitnesses
open CollectiveRadiationCertificate LeptonIntervals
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

def witness0 : Bool := match certificate with | .error _ => false | .ok c => c.energyExact && c.uvClosed && c.scaleCovariant
theorem witness0Passed : witness0=true := by decide +kernel
def witness1 : Bool := match certificate with | .error _ => false | .ok c => c.fourthPower && c.acoustic
theorem witness1Passed : witness1=true := by decide +kernel
def witness2 : Bool := match certificate with | .error _ => false | .ok c => c.laser
theorem witness2Passed : witness2=true := by decide +kernel
def witness3 : Bool := match certificate with | .error _ => false | .ok c => c.plasma
theorem witness3Passed : witness3=true := by decide +kernel
def witness4 : Bool := match certificate with | .error _ => false | .ok c => c.alfven
theorem witness4Passed : witness4=true := by decide +kernel
def witnesses : List Witness := [⟨"occupation","The complete finite word census preserves energy, closes its ultraviolet support and is exactly scale covariant.",witness0⟩,⟨"radiation-acoustic","Three-space radiation is fourth-power and fixed boundaries give whole harmonics.",witness1⟩,⟨"laser","Strict inversion, gain-over-loss and positive reciprocal linewidth close together.",witness2⟩,⟨"plasma","Oscillation and screening share the exact charge stiffness.",witness3⟩,⟨"alfven","Magnetic tension over inertia gives an exact positive squared carrier.",witness4⟩]
end SFT.Physics.CollectiveRadiationWitnesses
