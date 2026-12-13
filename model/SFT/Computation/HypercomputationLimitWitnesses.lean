import SFT.Computation.ComputationalLimit
namespace SFT.Computation.HypercomputationLimitWitnesses
open RecognitionDomain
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


def traceCheck : Bool := match completeEnumeration ["machine-a","machine-b"] with
 | .error _ => false
 | .ok [] => false
 | .ok (row :: _) => decide (row.2 = "machine-a")
def wordsCheck : Bool := match selfNegatingBoundary "accept" with
 | .ok result => decide (result = "reject")
 | .error _ => false
def rewriteCheck : Bool := match selfNegatingBoundary "reject" with
 | .ok result => decide (result = "accept")
 | .error _ => false
def witnesses : List Witness := [
 ⟨"computability-witness-1","computability exact operational witness 1 for SFT-COMP-CBL-HYPERCOMPUTATION-LIMIT-001",traceCheck⟩,
 ⟨"computability-witness-2","computability exact operational witness 2 for SFT-COMP-CBL-HYPERCOMPUTATION-LIMIT-001",wordsCheck⟩,
 ⟨"computability-witness-3","computability exact operational witness 3 for SFT-COMP-CBL-HYPERCOMPUTATION-LIMIT-001",rewriteCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Computation.HypercomputationLimitWitnesses
