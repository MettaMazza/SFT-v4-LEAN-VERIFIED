import SFT.MathematicsTranslation.LogicObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Logic

def dimensions (relation : String) : List Dimension := [
  binaryDimension "syntax" "syntax?" "imported-formula-language" "An imported language assumes the grammar." "generated-exact-syntax" "Every expression is generated.",
  binaryDimension "consequence" "consequence?" "imported-theorem-answer" "An imported answer cannot select the law." relation "The consequence follows from complete valuation and proof custody.",
  binaryDimension "orientation" "orientation?" "negative-truth-scalar" "Negative proof scalars violate the domain." "held-opposed-truth-label" "Truth orientation is structural.",
  binaryDimension "enumeration" "enumeration?" "sampled-models-or-proofs" "Samples cannot close a logic claim." "complete-declared-proof-model-census" "Every declared proof and model is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-depth-only" "One depth lacks a successor boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Logic
