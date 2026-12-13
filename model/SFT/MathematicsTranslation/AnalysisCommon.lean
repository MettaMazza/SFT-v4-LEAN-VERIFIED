import SFT.MathematicsTranslation.AnalysisObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Analysis

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "lost-analytic-carriers" "Lost carriers destroy convergence custody." "complete-generated-support" "Every carrier is retained.",
  binaryDimension "relation" "relation?" "imported-analysis-answer" "An imported theorem cannot select analysis." relation "The relation follows from exact support.",
  binaryDimension "phase" "phase?" "imaginary-or-negative-scalar" "Forbidden scalars violate the domain." "held-opposed-phase-structure" "Phase is structural.",
  binaryDimension "enumeration" "enumeration?" "selected-truncations" "Samples cannot close analysis." "complete-declared-truncation-census" "Every truncation is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened limit may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-support-only" "One support lacks a successor rule." "finite-support-successor-certificate" "Support extension is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Analysis
