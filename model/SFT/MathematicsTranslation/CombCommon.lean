import SFT.MathematicsTranslation.CombOperations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Comb

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "untracked-objects" "Untracked objects lose identity." "complete-generated-carriers" "Every carrier is generated and named.",
  binaryDimension "relation" "relation?" "imported-count-formula" "A formula name cannot select the result." relation "The count follows from complete incidence.",
  binaryDimension "symmetry" "symmetry?" "uncontrolled-identification" "Uncontrolled quotienting erases distinctions." "declared-order-or-symmetry" "Only the registered symmetry is quotiented.",
  binaryDimension "enumeration" "enumeration?" "selected-samples" "Samples cannot close a finite family." "complete-declared-census" "Every declared candidate appears once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened count may choose the law." "post-registry-exact-observation" "Exact observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-table-only" "A table lacks a successor boundary." "finite-successor-certificate" "The finite successor is explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Comb
