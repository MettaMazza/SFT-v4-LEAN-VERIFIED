import SFT.MathematicsTranslation.ArithmeticOperations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Arithmetic

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "untraced-number-symbol" "A symbol without a generated trace has no exact carrier." "generated-positive-finite-carrier" "The carrier is a complete positive finite Fold trace.",
  binaryDimension "relation" "relation?" "imported-named-operation" "A named conventional operation cannot select the result." relation "The relation is reconstructed from complete generated incidences.",
  binaryDimension "identity" "identity?" "ambiguous-representation" "Multiple unheld forms erase exact identity." "canonical-held-identity" "Canonical form and every held orientation are explicit.",
  binaryDimension "enumeration" "enumeration?" "selected-examples" "Examples cannot close the candidate space." "complete-declared-census" "Every candidate in the declared positive-finite grammar is enumerated once.",
  binaryDimension "proof" "proof?" "outcome-or-authority" "Outcome or authority is not a derivation." "root-bound-forward-forcing" "The dependency trace reaches the premise-free root and forces forward.",
  binaryDimension "observation" "observation?" "unrecorded-comparison" "An unrecorded match is not empirical evidence." "post-registry-exact-observation" "Exact observations open only after the value-free registry.",
  binaryDimension "generality" "generality?" "fixed-table-only" "A table alone has no generality certificate." "finite-successor-certificate" "Base and successor preserve the law at every supplied finite depth.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "A fitted exception adds a parameter." "dated-complete-no-extra-rule" "The dated family is complete and open only to lawful versioned extension."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Arithmetic
