import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumStateOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumStateForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "Which support coordinate preserves the quantum obligation?" "sampled-or-aliased-support" "sampled-or-aliased-support removes the required exact support structure." "complete-canonical-word-support" "complete-canonical-word-support retains the required exact support structure.",
  binaryDimension "composition" "Which composition coordinate preserves the quantum obligation?" "imported-vector-composition" "imported-vector-composition removes the required exact composition structure." relation (relation ++ " retains the required exact composition structure."),
  binaryDimension "phase" "Which phase coordinate preserves the quantum obligation?" "numeric-complex-amplitude-premise" "numeric-complex-amplitude-premise removes the required exact phase structure." "held-relative-phase-ledger" "held-relative-phase-ledger retains the required exact phase structure.",
  binaryDimension "record" "Which record coordinate preserves the quantum obligation?" "terminal-outcome-only" "terminal-outcome-only removes the required exact record structure." "complete-source-and-observation-record" "complete-source-and-observation-record retains the required exact record structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "selected-state-examples" "selected-state-examples removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-state-outcome" "preopened-state-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-physical-export" "silent-physical-export removes the required exact boundary structure." "explicit-formal-physical-handoff" "explicit-formal-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumStateForms
