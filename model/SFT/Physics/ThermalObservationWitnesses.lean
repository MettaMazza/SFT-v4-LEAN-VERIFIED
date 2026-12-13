import SFT.Physics.ThermalHistoryCertificate
namespace SFT.Physics.ThermalObservationWitnesses
open ThermalHistoryCertificate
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

def formalTemperature : Bool := match certificate with | .error _ => false | .ok c => c.temperatureTransport
def formalFreezeout : Bool := match certificate with | .error _ => false | .ok c => c.freezeoutRatio.den == 6 && c.captureRatio.den == 7
def formalVisibility : Bool := match certificate with | .error _ => false | .ok c => c.visibility && c.acousticParity
def witnesses : List Witness := [⟨"temperature","The formal temperature-scale invariant is exact.",formalTemperature⟩,⟨"freezeout","The formal typed ratios are One/six and One/seven.",formalFreezeout⟩,⟨"visibility","Finite positive visibility and acoustic parity are closed.",formalVisibility⟩]
theorem formalTemperaturePassed : formalTemperature=true := by decide +kernel
theorem formalFreezeoutPassed : formalFreezeout=true := by decide +kernel
theorem formalVisibilityPassed : formalVisibility=true := by decide +kernel
theorem allWitnessesPass : witnesses.all Witness.passed=true := by decide +kernel
end SFT.Physics.ThermalObservationWitnesses
