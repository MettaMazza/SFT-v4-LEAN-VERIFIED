import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumSimulationOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumSimulationForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "model" "Which model coordinate preserves the quantum obligation?" "imported-or-partial-quantum-model" "imported-or-partial-quantum-model removes the required exact model structure." "complete-source-bound-Fold-model" "complete-source-bound-Fold-model retains the required exact model structure.",
  binaryDimension "simulation" "Which simulation coordinate preserves the quantum obligation?" "opaque-or-target-selected-simulator" "opaque-or-target-selected-simulator removes the required exact simulation structure." relation (relation ++ " retains the required exact simulation structure."),
  binaryDimension "trace" "Which trace coordinate preserves the quantum obligation?" "terminal-output-only" "terminal-output-only removes the required exact trace structure." "complete-update-phase-observation-trace" "complete-update-phase-observation-trace retains the required exact trace structure.",
  binaryDimension "resource" "Which resource coordinate preserves the quantum obligation?" "hidden-support-or-verifier-resource" "hidden-support-or-verifier-resource removes the required exact resource structure." "complete-support-depth-round-and-record-ledger" "complete-support-depth-round-and-record-ledger retains the required exact resource structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "sampled-or-favorable-cases" "sampled-or-favorable-cases removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-simulation-outcome" "preopened-simulation-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-physical-or-unrestricted-export" "silent-physical-or-unrestricted-export removes the required exact boundary structure." "explicit-formal-finite-physical-handoff" "explicit-formal-finite-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumSimulationForms
