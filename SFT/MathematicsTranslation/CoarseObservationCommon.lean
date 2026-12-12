import SFT.MathematicsTranslation.CoarseObservationObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.CoarseObservation

def dimensions (relation : String) : List Dimension := [
  binaryDimension "source" "source?" "partial-source-support" "Missing sources change every fibre." "complete-canonical-source-support" "Every source form is retained.",
  binaryDimension "map" "map?" "opaque-or-chosen-summary" "A chosen map cannot be forced." relation "The complete generated map supplies the law.",
  binaryDimension "target" "target?" "implicit-retention-target" "An implicit target can select a partition." "registered-observation-distinction" "Every required distinction is frozen.",
  binaryDimension "loss" "loss?" "scalar-only-loss" "A scalar hides which sources merged." "complete-closed-distinction-ledger" "Every closed pair remains explicit.",
  binaryDimension "enumeration" "enumeration?" "sampled-partitions" "Examples cannot close a coarsening law." "complete-declared-partition-product" "Every declared partition is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened result could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.CoarseObservation
