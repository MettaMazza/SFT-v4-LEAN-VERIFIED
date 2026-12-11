import SFT.MathematicsTranslation.EquationObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Equation

def dimensions (relation : String) : List Dimension := [
  binaryDimension "records" "records?" "lost-initial-boundary-record" "Lost records destroy well-posedness." "complete-record-custody" "Every record is retained.",
  binaryDimension "equation" "equation?" "imported-solution-answer" "An imported solution cannot select the law." relation "The relation follows from exact generation.",
  binaryDimension "orientation" "orientation?" "negative-change-scalar" "Negative proof scalars violate the domain." "held-opposed-change-label" "Direction is structural.",
  binaryDimension "enumeration" "enumeration?" "selected-solutions" "Samples cannot close uniqueness." "complete-declared-solution-census" "Every solution candidate is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened solution may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-grid-only" "One grid lacks a successor rule." "finite-depth-successor-certificate" "Depth extension is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Equation
