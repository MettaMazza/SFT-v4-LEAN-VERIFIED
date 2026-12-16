import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumHandoffOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumHandoffForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "ownership" "Which ownership coordinate preserves the quantum obligation?" "duplicated-or-implicit-owner" "duplicated-or-implicit-owner removes the required exact ownership structure." "single-registered-owner" "single-registered-owner retains the required exact ownership structure.",
  binaryDimension "handoff" "Which handoff coordinate preserves the quantum obligation?" "opaque-or-law-selecting-consumer" "opaque-or-law-selecting-consumer removes the required exact handoff structure." relation (relation ++ " retains the required exact handoff structure."),
  binaryDimension "payload" "Which payload coordinate preserves the quantum obligation?" "terminal-result-only" "terminal-result-only removes the required exact payload structure." "complete-formal-result-resource-and-boundary-payload" "complete-formal-result-resource-and-boundary-payload retains the required exact payload structure.",
  binaryDimension "downstream" "Which downstream coordinate preserves the quantum obligation?" "invented-downstream-value" "invented-downstream-value removes the required exact downstream structure." "explicit-owning-domain-measurement" "explicit-owning-domain-measurement retains the required exact downstream structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "selected-interfaces" "selected-interfaces removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "consumer-selected-law" "consumer-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "status" "Which status coordinate preserves the quantum obligation?" "suppressed-adverse-or-unresolved-handoff" "suppressed-adverse-or-unresolved-handoff removes the required exact status structure." "all-status-rows-preserved" "all-status-rows-preserved retains the required exact status structure.",
  binaryDimension "extension" "Which extension coordinate preserves the quantum obligation?" "permanently-closed-branch" "permanently-closed-branch removes the required exact extension structure." "dated-closure-open-lawful-extension" "dated-closure-open-lawful-extension retains the required exact extension structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumHandoffForms
