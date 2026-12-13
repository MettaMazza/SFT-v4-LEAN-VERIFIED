import SFT.Physics.CriticalityUniversality
namespace SFT.Physics.CriticalMeasuredWitnesses
open CriticalityUniversality LeptonIntervals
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

def criticalVector : Bool := let v := meanFieldExponents; v.beta == normalize 1 2 (by decide) && v.gamma == normalize 1 1 (by decide) && v.nu == normalize 1 2 (by decide) && v.delta == normalize 3 1 (by decide)
def cascadeVector : Bool := add cascadeExponents.structureFunction (normalize 1 1 (by decide)) == cascadeExponents.spectrumMagnitude
def witnesses : List Witness := [⟨"critical-vector","The formal critical vector is exactly one-half, One, one-half and three.",criticalVector⟩,⟨"cascade-vector","The formal cascade vector is exactly two-thirds and falling five-thirds magnitude.",cascadeVector⟩]
theorem criticalVectorPassed : criticalVector=true := rfl
theorem cascadeVectorPassed : cascadeVector=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.CriticalMeasuredWitnesses
