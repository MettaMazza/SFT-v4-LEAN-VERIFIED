import SFT.MathematicsTranslation.LinearOperations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Linear

def dimensions (relation : String) : List Dimension := [
  binaryDimension "coordinates" "coordinates?" "erased-coordinate-identity" "Erasure destroys the carrier." "ordered-generated-coordinate-carriers" "Every coordinate is generated and retained.",
  binaryDimension "relation" "relation?" "imported-linear-answer" "An imported theorem cannot select the result." relation "The relation follows from exact composition.",
  binaryDimension "orientation" "orientation?" "negative-scalar-shortcut" "A negative scalar violates the proof domain." "held-opposed-structural-orientation" "Orientation is carried by labels.",
  binaryDimension "enumeration" "enumeration?" "selected-vectors" "Samples cannot close a finite space." "complete-declared-coordinate-census" "Every candidate is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-matrix-only" "One table lacks a successor boundary." "finite-dimensional-successor-certificate" "Coordinate extension is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Linear
