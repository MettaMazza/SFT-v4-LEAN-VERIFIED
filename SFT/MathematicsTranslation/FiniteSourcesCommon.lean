import SFT.MathematicsTranslation.FiniteSourcesObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.FiniteSources

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-or-duplicated-support" "Partial or duplicate support changes source possibilities." "complete-canonical-support" "Every generated source form occurs once.",
  binaryDimension "position" "position?" "unlabelled-occurrences" "Unlabelled occurrences erase order and location." "retained-position-or-node-label" "Every occurrence retains its exact position or node.",
  binaryDimension "relation" "relation?" "imported-source-answer" "An imported model cannot force the source law." relation "The relation follows from complete generated support.",
  binaryDimension "path" "path?" "terminal-only-record" "A terminal-only record erases predecessor distinctions." "complete-transition-and-path-custody" "Every transition, adjacency and path alternative is retained.",
  binaryDimension "enumeration" "enumeration?" "sampled-source-forms" "Samples cannot close a source family." "complete-declared-source-product" "Every declared support coordinate is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its exact boundary are registered."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.FiniteSources
