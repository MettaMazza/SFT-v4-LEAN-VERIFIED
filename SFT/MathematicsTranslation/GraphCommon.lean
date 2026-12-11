import SFT.MathematicsTranslation.GraphOperations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Graph

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "anonymous-or-lost-vertices" "Lost vertices destroy identity." "complete-generated-vertices" "Every carrier is generated and named.",
  binaryDimension "incidence" "incidence?" "imported-edge-answer" "An imported graph answer cannot select the result." relation "The relation follows from exact incidence.",
  binaryDimension "orientation" "orientation?" "erased-direction" "Erasing direction changes causality." "declared-directed-or-undirected-boundary" "Orientation custody is explicit.",
  binaryDimension "enumeration" "enumeration?" "selected-subgraphs" "Samples cannot close a finite graph family." "complete-declared-graph-census" "Every declared candidate occurs once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens only after freeze.",
  binaryDimension "generality" "generality?" "fixed-example-only" "An example lacks a successor boundary." "finite-successor-certificate" "The finite successor construction is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Graph
