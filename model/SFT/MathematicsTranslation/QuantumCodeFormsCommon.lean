import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumCodeOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumCodeForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "code" "Which code coordinate preserves the quantum obligation?" "imported-or-partial-code" "imported-or-partial-code removes the required exact code structure." "complete-logical-physical-code-support" "complete-logical-physical-code-support retains the required exact code structure.",
  binaryDimension "correction" "Which correction coordinate preserves the quantum obligation?" "imported-recovery-or-threshold" "imported-recovery-or-threshold removes the required exact correction structure." relation (relation ++ " retains the required exact correction structure."),
  binaryDimension "fault" "Which fault coordinate preserves the quantum obligation?" "sampled-or-independent-only-faults" "sampled-or-independent-only-faults removes the required exact fault structure." "complete-registered-fault-family" "complete-registered-fault-family retains the required exact fault structure.",
  binaryDimension "record" "Which record coordinate preserves the quantum obligation?" "terminal-logical-output-only" "terminal-logical-output-only removes the required exact record structure." "complete-syndrome-environment-and-recovery-record" "complete-syndrome-environment-and-recovery-record retains the required exact record structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "selected-favorable-masks" "selected-favorable-masks removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-recovery-outcome" "preopened-recovery-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-physical-threshold-export" "silent-physical-threshold-export removes the required exact boundary structure." "explicit-formal-physical-threshold-handoff" "explicit-formal-physical-threshold-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumCodeForms
