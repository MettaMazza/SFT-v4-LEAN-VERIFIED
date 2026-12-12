import SFT.MathematicsTranslation.SignalSamplesObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.SignalSamples

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-signal-support" "Partial support changes the signal." "complete-position-labelled-support" "Every source position is retained.",
  binaryDimension "amplitude" "amplitude?" "floating-or-untyped-amplitude" "Untyped or floating values violate exact custody." "exact-part-and-held-label" "Every amplitude is an exact part with a retained label.",
  binaryDimension "relation" "relation?" "imported-signal-answer" "An imported signal theorem cannot force the law." relation "The relation follows from complete generated support.",
  binaryDimension "record" "record?" "terminal-or-samples-only" "Samples alone can erase source alternatives." "source-sample-reconstruction-ledger" "Source, sample, alias and reconstruction rows remain linked.",
  binaryDimension "enumeration" "enumeration?" "sampled-signal-forms" "Examples cannot close the grammar." "complete-declared-signal-product" "Every declared candidate is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its boundary are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.SignalSamples
