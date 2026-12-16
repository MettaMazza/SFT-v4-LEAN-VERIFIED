import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumLearningOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumLearningForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "problem" "Which problem coordinate preserves the quantum obligation?" "imported-or-target-shaped-learning-problem" "imported-or-target-shaped-learning-problem removes the required exact problem structure." "registered-source-target-resource-problem" "registered-source-target-resource-problem retains the required exact problem structure.",
  binaryDimension "learning" "Which learning coordinate preserves the quantum obligation?" "pretrained-or-selected-learner" "pretrained-or-selected-learner removes the required exact learning structure." relation (relation ++ " retains the required exact learning structure."),
  binaryDimension "trace" "Which trace coordinate preserves the quantum obligation?" "terminal-prediction-only" "terminal-prediction-only removes the required exact trace structure." "complete-example-hypothesis-branch-observation-trace" "complete-example-hypothesis-branch-observation-trace retains the required exact trace structure.",
  binaryDimension "resource" "Which resource coordinate preserves the quantum obligation?" "hidden-sample-query-or-physical-resource" "hidden-sample-query-or-physical-resource removes the required exact resource structure." "complete-sample-query-depth-and-record-ledger" "complete-sample-query-depth-and-record-ledger retains the required exact resource structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "sampled-favorable-hypotheses" "sampled-favorable-hypotheses removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-training-or-heldout-outcome" "preopened-training-or-heldout-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-advantage-or-physical-export" "silent-advantage-or-physical-export removes the required exact boundary structure." "explicit-formal-finite-physical-handoff" "explicit-formal-finite-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumLearningForms
