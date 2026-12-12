import SFT.MathematicsTranslation.PrivacyFormsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.PrivacyForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "secret" "secret?" "partial-protected-support" "Omitted protected forms falsify leakage." "complete-protected-source-support" "Every protected form is retained.",
  binaryDimension "observation" "observation?" "implicit-adversary-view" "An implicit view hides disclosure." relation "The complete adversary observation supplies the law.",
  binaryDimension "side-information" "side-information?" "undeclared-side-channel" "Hidden side information changes anonymity." "registered-side-information-custody" "Every auxiliary record is declared.",
  binaryDimension "loss" "loss?" "scalar-privacy-score" "A scalar hides which distinctions leaked." "complete-leaked-distinction-ledger" "Every separated pair is retained.",
  binaryDimension "enumeration" "enumeration?" "sampled-adversaries" "Samples cannot close privacy." "complete-declared-observation-product" "Every source/view combination is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "target" "target?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.PrivacyForms
