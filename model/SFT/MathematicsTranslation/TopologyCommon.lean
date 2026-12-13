import SFT.MathematicsTranslation.TopologyObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Topology

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "lost-topological-carriers" "Lost carriers destroy observation." "complete-generated-support" "Every carrier is retained.",
  binaryDimension "relation" "relation?" "imported-topological-answer" "An imported theorem cannot select topology." relation "The relation follows from exact observation.",
  binaryDimension "absence" "absence?" "numeric-zero-premise" "Conventional zero is not an SFT object." "structural-absence-boundary" "Absence is structural.",
  binaryDimension "enumeration" "enumeration?" "selected-open-families" "Samples cannot close topology." "complete-declared-topology-census" "Every family is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened invariant may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-complex-only" "One complex lacks a successor rule." "finite-complex-successor-certificate" "Cell extension is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Topology
