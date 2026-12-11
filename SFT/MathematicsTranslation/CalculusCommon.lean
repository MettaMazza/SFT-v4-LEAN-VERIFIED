import SFT.MathematicsTranslation.CalculusObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Calculus

def dimensions (relation : String) : List Dimension := [
  binaryDimension "values" "values?" "lost-sample-identity" "Lost values destroy local change." "complete-generated-values" "Every value is retained.",
  binaryDimension "change" "change?" "imported-calculus-answer" "An imported theorem cannot select change." relation "The law follows from exact differences.",
  binaryDimension "orientation" "orientation?" "negative-change-scalar" "Negative proof scalars violate the domain." "held-opposed-change-label" "Direction is structural.",
  binaryDimension "enumeration" "enumeration?" "selected-refinements" "Samples cannot close convergence." "complete-declared-refinement-census" "Every refinement is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened limit may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-grid-only" "One grid lacks a successor rule." "finite-refinement-successor-certificate" "Refinement is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Calculus
