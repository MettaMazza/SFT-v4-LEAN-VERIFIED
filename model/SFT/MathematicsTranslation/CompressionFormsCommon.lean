import SFT.MathematicsTranslation.CompressionFormsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.CompressionForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "source" "source?" "partial-source-support" "Partial support changes the compression problem." "complete-canonical-source" "Every source word and position is retained.",
  binaryDimension "code" "code?" "noninvertible-or-hidden-code" "A hidden or noninvertible code cannot prove reconstruction." relation "The complete generated code relation is retained.",
  binaryDimension "loss" "loss?" "erased-closed-forms" "Erasing predecessors hides information loss." "retained-reconstruction-and-loss-ledger" "Every reconstructed and closed distinction is recorded.",
  binaryDimension "resource" "resource?" "unitless-or-fitted-cost" "A fitted or unitless cost cannot force a minimum." "exact-code-units-and-parts" "Rates, lengths and distortions retain exact units.",
  binaryDimension "enumeration" "enumeration?" "sampled-codes" "Examples cannot prove optimality." "complete-declared-code-product" "Every registered code candidate is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.CompressionForms
