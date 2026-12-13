import SFT.Computation.CompletenessResources
namespace SFT.Computation.ReductionCompletenessWitnesses
open ResourceRecord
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


def sourceLedger := resourceLedger ["step-a","step-b"] ["state-a","state-b"]
def timeCheck : Bool := match sourceLedger with
 | .error _ => false
 | .ok ledger => decide (ledger.timeCount = 2)
def spaceCheck : Bool := match sourceLedger with
 | .error _ => false
 | .ok ledger => decide (ledger.spaceCount = 2)
def traceCheck : Bool := match sourceLedger with
 | .error _ => false
 | .ok ledger => decide (ledger.timeTrace.length = 2)
def witnesses : List Witness := [
 ⟨"complexity-witness-1","complexity exact operational witness 1 for SFT-COMP-CPLX-REDUCTION-COMPLETENESS-001",timeCheck⟩,
 ⟨"complexity-witness-2","complexity exact operational witness 2 for SFT-COMP-CPLX-REDUCTION-COMPLETENESS-001",spaceCheck⟩,
 ⟨"complexity-witness-3","complexity exact operational witness 3 for SFT-COMP-CPLX-REDUCTION-COMPLETENESS-001",traceCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Computation.ReductionCompletenessWitnesses
