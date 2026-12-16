import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumValidationOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumValidationForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "coverage" "Which coverage coordinate preserves the quantum obligation?" "partial-or-selected-family-coverage" "partial-or-selected-family-coverage removes the required exact coverage structure." "complete-frozen-family-coverage" "complete-frozen-family-coverage retains the required exact coverage structure.",
  binaryDimension "validation" "Which validation coordinate preserves the quantum obligation?" "handwritten-or-self-asserted-validation" "handwritten-or-self-asserted-validation removes the required exact validation structure." relation (relation ++ " retains the required exact validation structure."),
  binaryDimension "receipt" "Which receipt coordinate preserves the quantum obligation?" "unbound-or-stale-receipt" "unbound-or-stale-receipt removes the required exact receipt structure." "current-reproduced-engine-receipt" "current-reproduced-engine-receipt retains the required exact receipt structure.",
  binaryDimension "evidence" "Which evidence coordinate preserves the quantum obligation?" "missing-control-observation-or-certificate" "missing-control-observation-or-certificate removes the required exact evidence structure." "complete-control-observation-independent-certificate" "complete-control-observation-independent-certificate retains the required exact evidence structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "sampled-or-favorable-rows" "sampled-or-favorable-rows removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-lock" "outcome-selected-lock removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "adverse" "Which adverse coordinate preserves the quantum obligation?" "suppressed-adverse-or-absent-row" "suppressed-adverse-or-absent-row removes the required exact adverse structure." "all-status-and-ownership-rows-preserved" "all-status-and-ownership-rows-preserved retains the required exact adverse structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-physical-or-extension-closure" "silent-physical-or-extension-closure removes the required exact boundary structure." "dated-lock-explicit-handoffs-open-extension" "dated-lock-explicit-handoffs-open-extension retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumValidationForms
