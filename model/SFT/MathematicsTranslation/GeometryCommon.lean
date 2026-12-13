import SFT.MathematicsTranslation.GeometryObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Geometry

def dimensions (relation : String) : List Dimension := [
  binaryDimension "points" "points?" "anonymous-or-lost-points" "Lost point identity destroys incidence." "named-generated-points" "Every point is retained.",
  binaryDimension "relation" "relation?" "imported-geometric-answer" "An imported theorem cannot select geometry." relation "The relation follows from exact incidence.",
  binaryDimension "orientation" "orientation?" "negative-coordinate-shortcut" "A negative proof scalar violates the domain." "held-opposed-orientation" "Orientation is structural.",
  binaryDimension "enumeration" "enumeration?" "selected-configurations" "Samples cannot close geometry." "complete-declared-configuration-census" "Every configuration is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-diagram-only" "One diagram lacks a successor rule." "finite-geometric-successor-certificate" "Point extension is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Geometry
