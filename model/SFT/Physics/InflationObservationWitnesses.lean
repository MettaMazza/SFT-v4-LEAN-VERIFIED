import SFT.Physics.InflationGrowthCertificate
namespace SFT.Physics.InflationObservationWitnesses
open InflationGrowthCertificate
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

def formalCover : Bool := match certificate with | .error _ => false | .ok c => c.depth == 5 && c.support == 32
def formalPartition : Bool := match certificate with | .error _ => false | .ok c => c.completePrimordialPartition
def formalGrowth : Bool := match certificate with | .error _ => false | .ok c => c.strictGrowth && c.transfer
def witnesses : List Witness := [⟨"cover","The formal cover is depth five and support thirty-two.",formalCover⟩,⟨"partition","The formal scalar/tensor partition closes exactly to One.",formalPartition⟩,⟨"growth","The formal two-step growth and component transfer are exact.",formalGrowth⟩]
theorem formalCoverPassed : formalCover=true := by decide +kernel
theorem formalPartitionPassed : formalPartition=true := by decide +kernel
theorem formalGrowthPassed : formalGrowth=true := by decide +kernel
theorem allWitnessesPass : witnesses.all Witness.passed=true := by decide +kernel
end SFT.Physics.InflationObservationWitnesses
