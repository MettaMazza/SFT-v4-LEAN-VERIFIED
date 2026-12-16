import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumCommunicationOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumCommunicationForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "channel" "Which channel coordinate preserves the quantum obligation?" "partial-or-opaque-channel" "partial-or-opaque-channel removes the required exact channel structure." "complete-source-image-environment-relation" "complete-source-image-environment-relation retains the required exact channel structure.",
  binaryDimension "communication" "Which communication coordinate preserves the quantum obligation?" "imported-protocol-or-security-answer" "imported-protocol-or-security-answer removes the required exact communication structure." relation (relation ++ " retains the required exact communication structure."),
  binaryDimension "transcript" "Which transcript coordinate preserves the quantum obligation?" "terminal-message-only" "terminal-message-only removes the required exact transcript structure." "complete-causal-message-and-record-transcript" "complete-causal-message-and-record-transcript retains the required exact transcript structure.",
  binaryDimension "resource" "Which resource coordinate preserves the quantum obligation?" "hidden-shared-or-adversary-resource" "hidden-shared-or-adversary-resource removes the required exact resource structure." "complete-link-round-support-and-adversary-ledger" "complete-link-round-support-and-adversary-ledger retains the required exact resource structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "selected-favorable-cases" "selected-favorable-cases removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-communication-outcome" "preopened-communication-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-security-or-physical-export" "silent-security-or-physical-export removes the required exact boundary structure." "explicit-formal-security-and-physical-handoff" "explicit-formal-security-and-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumCommunicationForms
