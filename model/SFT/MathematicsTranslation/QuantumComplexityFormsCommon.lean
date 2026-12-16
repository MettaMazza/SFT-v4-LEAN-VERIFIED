import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumComplexityOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumComplexityForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "input" "Which input coordinate preserves the quantum obligation?" "ambiguous-or-mismatched-size" "ambiguous-or-mismatched-size removes the required exact input structure." "canonical-input-and-promise-size" "canonical-input-and-promise-size retains the required exact input structure.",
  binaryDimension "complexity" "Which complexity coordinate preserves the quantum obligation?" "imported-class-or-bound" "imported-class-or-bound removes the required exact complexity structure." relation (relation ++ " retains the required exact complexity structure."),
  binaryDimension "resource" "Which resource coordinate preserves the quantum obligation?" "partial-cost-coordinate" "partial-cost-coordinate removes the required exact resource structure." "complete-time-space-query-depth-record-vector" "complete-time-space-query-depth-record-vector retains the required exact resource structure.",
  binaryDimension "comparison" "Which comparison coordinate preserves the quantum obligation?" "different-problem-or-observation" "different-problem-or-observation removes the required exact comparison structure." "same-problem-same-observation-comparison" "same-problem-same-observation-comparison retains the required exact comparison structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "sampled-favorable-cases" "sampled-favorable-cases removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-complexity-outcome" "preopened-complexity-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-asymptotic-or-physical-export" "silent-asymptotic-or-physical-export removes the required exact boundary structure." "explicit-finite-asymptotic-and-physical-handoff" "explicit-finite-asymptotic-and-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumComplexityForms
