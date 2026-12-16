import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumAlgorithmOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumAlgorithmForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "problem" "Which problem coordinate preserves the quantum obligation?" "imported-or-underspecified-problem" "imported-or-underspecified-problem removes the required exact problem structure." "complete-registered-input-and-promise-grammar" "complete-registered-input-and-promise-grammar retains the required exact problem structure.",
  binaryDimension "algorithm" "Which algorithm coordinate preserves the quantum obligation?" "imported-quantum-answer" "imported-quantum-answer removes the required exact algorithm structure." relation (relation ++ " retains the required exact algorithm structure."),
  binaryDimension "execution" "Which execution coordinate preserves the quantum obligation?" "sampled-or-terminal-only-run" "sampled-or-terminal-only-run removes the required exact execution structure." "complete-branchwise-reversible-trace" "complete-branchwise-reversible-trace retains the required exact execution structure.",
  binaryDimension "resource" "Which resource coordinate preserves the quantum obligation?" "partial-or-unmatched-cost" "partial-or-unmatched-cost removes the required exact resource structure." "same-problem-complete-resource-ledger" "same-problem-complete-resource-ledger retains the required exact resource structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "selected-favorable-cases" "selected-favorable-cases removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-algorithm-outcome" "preopened-algorithm-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-physical-or-speedup-export" "silent-physical-or-speedup-export removes the required exact boundary structure." "explicit-formal-physical-and-comparison-handoff" "explicit-formal-physical-and-comparison-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumAlgorithmForms
