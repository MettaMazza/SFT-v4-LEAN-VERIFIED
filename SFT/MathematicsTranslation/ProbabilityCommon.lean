import SFT.MathematicsTranslation.ProbabilityObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Probability

def dimensions (relation : String) : List Dimension := [
  binaryDimension "ontology" "ontology?" "ontic-randomness-premise" "Ontic randomness is an imported premise." "generated-path-support" "All paths are deterministically generated.",
  binaryDimension "relation" "relation?" "imported-statistical-answer" "An imported answer cannot select the law." relation "The relation follows from complete support custody.",
  binaryDimension "weight" "weight?" "float-or-negative-weight" "Floating or negative proof weights violate exactness." "exact-positive-fraction-weight" "Weights are exact positive fractions and absence is structural.",
  binaryDimension "enumeration" "enumeration?" "sampled-favourable-outcomes" "Samples cannot close a support claim." "complete-declared-branch-census" "Every declared branch is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-sample-only" "One sample has no successor boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Probability
