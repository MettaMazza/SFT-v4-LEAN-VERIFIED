import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.ReversibleObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ReversibleQuantumForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "Which carrier coordinate preserves the quantum obligation?" "partial-or-aliased-configuration" "partial-or-aliased-configuration removes the required exact carrier structure." "complete-canonical-configuration" "complete-canonical-configuration retains the required exact carrier structure.",
  binaryDimension "transition" "Which transition coordinate preserves the quantum obligation?" "many-to-one-or-partial-transition" "many-to-one-or-partial-transition removes the required exact transition structure." "source-complete-one-to-one-transition" "source-complete-one-to-one-transition retains the required exact transition structure.",
  binaryDimension "relation" "Which relation coordinate preserves the quantum obligation?" "imported-reversible-answer" "imported-reversible-answer removes the required exact relation structure." relation (relation ++ " retains the required exact relation structure."),
  binaryDimension "trace" "Which trace coordinate preserves the quantum obligation?" "terminal-output-only" "terminal-output-only removes the required exact trace structure." "complete-forward-and-inverse-trace" "complete-forward-and-inverse-trace retains the required exact trace structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "sampled-reversible-examples" "sampled-reversible-examples removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-execution-outcome" "preopened-execution-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-physical-or-quantum-export" "silent-physical-or-quantum-export removes the required exact boundary structure." "explicit-logical-physical-handoff" "explicit-logical-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ReversibleQuantumForms
