import SFT.MathematicsTranslation.NoiseFormsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.NoiseForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "source" "source?" "partial-source-support" "Omitted sources hide predecessors." "complete-canonical-source-support" "Every source word is retained.",
  binaryDimension "action" "action?" "opaque-or-random-perturbation" "Opaque randomness hides the exact transformation." relation "Every action mask and image is explicit.",
  binaryDimension "trace" "trace?" "scalar-error-only" "A scalar erases changed positions and labels." "complete-position-action-trace" "Every changed position retains old/new labels.",
  binaryDimension "inference" "inference?" "chosen-likely-predecessor" "Likelihood selection imports a prior." "complete-predecessor-class" "Every consistent predecessor remains open.",
  binaryDimension "enumeration" "enumeration?" "sampled-error-patterns" "Samples cannot close a budget." "complete-declared-mask-product" "Every registered mask is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.NoiseForms
