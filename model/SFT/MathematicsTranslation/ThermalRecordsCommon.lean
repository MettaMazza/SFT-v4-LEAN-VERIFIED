import SFT.MathematicsTranslation.ThermalRecordsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.ThermalRecords

def dimensions (relation : String) : List Dimension := [
  binaryDimension "record" "record?" "partial-record-support" "Missing record forms hide physical custody." "complete-logical-record-support" "Every logical record form is retained.",
  binaryDimension "transition" "transition?" "opaque-or-imported-erasure" "An opaque erasure hides predecessors." relation "The complete transition relation supplies the law.",
  binaryDimension "predecessor" "predecessor?" "discarded-predecessor" "Discarding labels destroys reversal evidence." "held-predecessor-custody" "Every required reverse label is retained.",
  binaryDimension "physical-boundary" "physical-boundary?" "information-equals-energy" "Equality imports a physical model." "typed-physical-translation-boundary" "Information and physical ledgers remain distinct.",
  binaryDimension "enumeration" "enumeration?" "sampled-record-cycles" "Examples cannot close the interface." "complete-declared-record-product" "Every record, transition and reset row is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ThermalRecords
