import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumLimitOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumLimitForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "model" "Which model coordinate preserves the quantum obligation?" "imported-or-incomplete-limit-model" "imported-or-incomplete-limit-model removes the required exact model structure." "complete-classical-quantum-Fold-model" "complete-classical-quantum-Fold-model retains the required exact model structure.",
  binaryDimension "limit" "Which limit coordinate preserves the quantum obligation?" "assumed-or-bounded-extrapolated-limit" "assumed-or-bounded-extrapolated-limit removes the required exact limit structure." relation (relation ++ " retains the required exact limit structure."),
  binaryDimension "trace" "Which trace coordinate preserves the quantum obligation?" "terminal-answer-only" "terminal-answer-only removes the required exact trace structure." "complete-source-phase-joint-observation-trace" "complete-source-phase-joint-observation-trace retains the required exact trace structure.",
  binaryDimension "resource" "Which resource coordinate preserves the quantum obligation?" "hidden-oracle-or-physical-resource" "hidden-oracle-or-physical-resource removes the required exact resource structure." "complete-support-time-space-query-and-record-ledger" "complete-support-time-space-query-and-record-ledger retains the required exact resource structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "selected-favorable-cases" "selected-favorable-cases removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-limit-outcome" "preopened-limit-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-unrestricted-or-physical-export" "silent-unrestricted-or-physical-export removes the required exact boundary structure." "explicit-formal-finite-physical-handoff" "explicit-formal-finite-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumLimitForms
