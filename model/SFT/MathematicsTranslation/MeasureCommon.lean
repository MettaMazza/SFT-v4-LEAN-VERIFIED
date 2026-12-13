import SFT.MathematicsTranslation.MeasureObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Measure

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "imported-continuum-support" "An imported continuum assumes the carrier." "generated-finite-support" "Every support label is generated.",
  binaryDimension "measure" "measure?" "imported-measure-answer" "An imported answer cannot select the law." relation "The exact relation follows from support custody.",
  binaryDimension "orientation" "orientation?" "negative-signed-scalar" "Negative proof scalars violate the domain." "held-opposed-positive-ledger" "Orientation is structural and magnitudes remain positive.",
  binaryDimension "enumeration" "enumeration?" "selected-subsets-or-partitions" "Samples cannot close the relation." "complete-declared-support-census" "Every declared support, cover or refinement is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-support-only" "One support lacks a successor boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Measure
