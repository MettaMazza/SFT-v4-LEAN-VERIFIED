import SFT.MathematicsTranslation.InformationValidationObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.InformationValidation

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-validation-support" "Omitted claims or evidence rows invalidate completeness." "complete-frozen-receipt-support" "Every frozen claim and evidence row is retained.",
  binaryDimension "relation" "relation?" "asserted-validation-label" "A label cannot validate a claim." relation "The complete generated receipt relation supplies the law.",
  binaryDimension "identity" "identity?" "stale-or-unbound-certificate" "A stale certificate cannot bind the current receipt." "current-receipt-certificate-binding" "Each certificate binds exactly one current receipt.",
  binaryDimension "disposition" "disposition?" "favorable-only-selection" "Selecting favorable rows destroys empirical custody." "complete-disposition-custody" "Favorable, adverse, absent, unresolved and boundary rows are retained.",
  binaryDimension "enumeration" "enumeration?" "sampled-validation-rows" "A sample cannot close the validation vector." "complete-declared-validation-product" "Every declared validation row is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "Every dependency reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "authority" "authority?" "validator-edited-to-pass" "Changing authority voids the result." "immutable-engine-authority" "The protected engine and verifier remain sealed."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.InformationValidation
