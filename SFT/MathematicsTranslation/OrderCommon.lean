import SFT.MathematicsTranslation.OrderObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Order

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carriers" "carriers?" "untracked-order-carriers" "Lost carriers destroy comparison." "complete-generated-order-carriers" "Every carrier is retained.",
  binaryDimension "relation" "relation?" "imported-order-answer" "An imported theorem cannot select the order." relation "The law follows from complete comparisons.",
  binaryDimension "absence" "absence?" "numeric-zero-premise" "Conventional zero is not an SFT object." "structural-absence-boundary" "Absence is represented structurally.",
  binaryDimension "enumeration" "enumeration?" "selected-comparisons" "Samples cannot close an order." "complete-declared-comparison-census" "Every pair or family is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-poset-only" "One table lacks a successor boundary." "finite-order-successor-certificate" "Carrier extension is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Order
