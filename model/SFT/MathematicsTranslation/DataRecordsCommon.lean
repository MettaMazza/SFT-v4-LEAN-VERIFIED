import SFT.MathematicsTranslation.DataRecordsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.DataRecords

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "partial-record-carrier" "A partial carrier can omit a registered record." "complete-source-bound-carrier" "Every registered record identity occurs exactly once.",
  binaryDimension "identity" "identity?" "mutable-presentation-identity" "Presentation or mutable location does not preserve record identity." "canonical-content-and-source-identity" "Exact content and retained source determine identity.",
  binaryDimension "relation" "relation?" "imported-record-answer" "An imported schema or answer cannot force the law." relation "The registered relation follows from complete record structure.",
  binaryDimension "custody" "custody?" "unrecorded-transformation" "An unrecorded step breaks reconstruction." "complete-provenance-custody" "Every transformation and parent record is retained.",
  binaryDimension "enumeration" "enumeration?" "sampled-records" "A sample cannot close dataset completeness." "complete-declared-record-product" "Every declared record coordinate is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forward forcing." "root-bound-forward-forcing" "The derivation retains its chain to the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception introduces a choice or fitted parameter." "finite-successor-or-explicit-boundary" "Extension and its boundary are exact and registered."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.DataRecords
