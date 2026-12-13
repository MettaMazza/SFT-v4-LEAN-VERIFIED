import SFT.MathematicsTranslation.AlextOperations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Alext

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "imported-scalar-field" "An imported field assumes the object." "generated-exact-structure" "The carrier is a finite exact structure.",
  binaryDimension "relation" "relation?" "named-theorem-result" "A theorem name cannot select the law." relation "The relation is explicitly constructed.",
  binaryDimension "identity" "identity?" "decimal-or-symbol-only" "A symbol or decimal lacks exact identity." "defining-balance-and-record" "Defining identities and records are complete.",
  binaryDimension "enumeration" "enumeration?" "selected-example" "One example cannot close." "complete-declared-product" "Every declared alternative is enumerated.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "Preopened outcomes may select the law." "post-registry-exact-observation" "Observation opens after registry freeze.",
  binaryDimension "generality" "generality?" "fixed-table-only" "A table has no successor certificate." "finite-successor-or-explicit-boundary" "Generality or its limit is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "A fitted exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is allowed."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Alext
