import SFT.Physics.CollectiveRadiationCertificate
namespace SFT.Physics.CollectiveObservationWitnesses
open CollectiveRadiationCertificate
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

def formalOccupation : Bool := match certificate with | .error _ => false | .ok c => c.energyExact && c.scaleCovariant
def formalResponse : Bool := match certificate with | .error _ => false | .ok c => c.fourthPower && c.acoustic && c.laser
def formalCollective : Bool := match certificate with | .error _ => false | .ok c => c.plasma && c.alfven
def witnesses : List Witness := [⟨"occupation","Finite support and scale covariance are closed.",formalOccupation⟩,⟨"response","Fourth power, acoustics and laser are closed.",formalResponse⟩,⟨"collective","Plasma and Alfvén squared carriers are closed.",formalCollective⟩]
theorem formalOccupationPassed : formalOccupation=true := by decide +kernel
theorem formalResponsePassed : formalResponse=true := by decide +kernel
theorem formalCollectivePassed : formalCollective=true := by decide +kernel
theorem allWitnessesPass : witnesses.all Witness.passed=true := by decide +kernel
end SFT.Physics.CollectiveObservationWitnesses
