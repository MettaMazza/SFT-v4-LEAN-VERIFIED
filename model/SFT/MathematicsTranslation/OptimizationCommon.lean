import SFT.MathematicsTranslation.OptimizationObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Optimization

def dimensions (relation : String) : List Dimension := [
  binaryDimension "feasibility" "feasibility?" "selected-feasible-candidates" "Selected candidates may hide alternatives." "complete-generated-feasible-support" "Every feasible form is generated.",
  binaryDimension "objective" "objective?" "imported-optimum-answer" "An imported optimum cannot select the law." relation "The exact order follows from the declared objective.",
  binaryDimension "orientation" "orientation?" "negative-cost-scalar" "Negative proof scalars violate the domain." "positive-cost-held-orientation" "Magnitude stays positive and direction is structural.",
  binaryDimension "enumeration" "enumeration?" "sampled-search" "Samples cannot close optimality." "complete-declared-candidate-census" "Every declared candidate is compared.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-instance-only" "One instance lacks a successor boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Optimization
