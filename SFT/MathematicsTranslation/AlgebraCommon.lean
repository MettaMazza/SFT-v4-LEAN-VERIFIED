import SFT.MathematicsTranslation.AlgebraObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Algebra

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "unclosed-support" "An image escapes the carrier." "complete-generated-support" "Every carrier is retained.",
  binaryDimension "operation" "operation?" "imported-operation-laws" "Imported axioms cannot select structure." relation "The law follows from the operation census.",
  binaryDimension "identity" "identity?" "unwitnessed-special-element" "An assumed identity adds a premise." "witnessed-identity-or-absence" "Special carriers are enumerated.",
  binaryDimension "enumeration" "enumeration?" "selected-tuples" "Samples cannot close an identity." "complete-operation-tuple-census" "Every tuple is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened table may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-table-only" "One table lacks a successor rule." "finite-successor-certificate" "Carrier extension is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Algebra
