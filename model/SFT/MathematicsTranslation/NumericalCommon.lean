import SFT.MathematicsTranslation.NumericalObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Numerical

def dimensions (relation : String) : List Dimension := [
  binaryDimension "representation" "representation?" "floating-or-opaque-number" "Opaque numerical carriers lose exact provenance." "exact-generated-fraction-record" "Numerator, denominator and normalization are retained.",
  binaryDimension "numerical-law" "numerical-law?" "imported-numerical-answer" "An imported answer cannot select the law." relation "The relation follows from exact generated operations.",
  binaryDimension "orientation" "orientation?" "negative-error-scalar" "Negative proof scalars violate the domain." "ordered-gap-or-held-orientation" "Error direction is structural and magnitude is nonnegative exact.",
  binaryDimension "enumeration" "enumeration?" "sampled-inputs" "Samples cannot close a declared numerical grammar." "complete-declared-input-census" "Every declared exact input is checked.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "single-resolution-only" "One resolution lacks a successor certificate." "finite-successor-or-explicit-boundary" "Refinement and its boundary are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Numerical
