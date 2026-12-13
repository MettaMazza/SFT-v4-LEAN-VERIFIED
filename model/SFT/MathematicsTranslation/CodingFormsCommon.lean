import SFT.MathematicsTranslation.CodingFormsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.CodingForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-code-support" "A partial codebook cannot establish separation or decoding." "complete-canonical-code-support" "Every valid source and codeword is retained.",
  binaryDimension "relation" "relation?" "imported-or-opaque-code-rule" "An imported rule cannot be structurally forced." relation "The complete generated relation supplies the coding law.",
  binaryDimension "error" "error?" "sampled-or-untyped-error" "A sample or untyped error hides masks and predecessors." "complete-typed-error-support" "Every declared error action and position is retained.",
  binaryDimension "decoder" "decoder?" "chosen-likely-codeword" "Likelihood selection imports an unforced prior." "complete-predecessor-decoder" "Every compatible codeword remains until structure makes it unique.",
  binaryDimension "enumeration" "enumeration?" "sampled-code-forms" "Examples cannot close a coding law." "complete-declared-code-product" "Every declared code, mask and decoder cell is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "target" "target?" "preopened-target" "A preopened result could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.CodingForms
