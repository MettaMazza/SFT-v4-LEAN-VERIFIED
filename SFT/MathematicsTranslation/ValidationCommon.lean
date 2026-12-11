import SFT.MathematicsTranslation.ValidationObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Validation

def dimensions (relation : String) : List Dimension := [
  binaryDimension "coverage" "coverage?" "partial-or-duplicate-vector" "Partial or duplicate coverage is invalid." "complete-disjoint-receipt-vector" "Every owned receipt occurs exactly once.",
  binaryDimension "validation" "validation?" "declared-pass-without-record" "A declared pass is not evidence." relation "The vector is reconstructed from sealed records.",
  binaryDimension "outcome" "outcome?" "favorable-only-selection" "Favorable-only selection violates empirical custody." "all-outcome-classes-retained" "Every result class is preserved.",
  binaryDimension "enumeration" "enumeration?" "sampled-claims" "Samples cannot close a field vector." "complete-frozen-census-reconciliation" "Every frozen obligation is reconciled.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "Every claim reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "authority" "authority?" "mutable-authority" "Mutable authority invalidates comparison." "unchanged-sealed-authority" "Both protected seals remain unchanged.",
  binaryDimension "extension" "extension?" "permanent-lock-or-fit" "Permanent closure or fit blocks lawful science." "dated-complete-extension-open" "Completion is dated and open to lawful extension."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Validation
