import SFT.MathematicsTranslation.QuantumRecordsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.QuantumRecords

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-state-support" "Omitted forms falsify correspondence." "complete-generated-support" "Every support form is retained.",
  binaryDimension "correspondence" "correspondence?" "imported-model-equivalence" "An imported model cannot force equivalence." relation "The exact generated relation supplies the correspondence.",
  binaryDimension "record" "record?" "unretained-observation-class" "Missing records hide predecessors." "complete-observation-record-custody" "Every class and predecessor is retained.",
  binaryDimension "ownership" "ownership?" "duplicated-quantum-dynamics" "Duplication lets this branch select downstream law." "support-only-ownership-boundary" "Operational dynamics remain downstream.",
  binaryDimension "enumeration" "enumeration?" "sampled-correspondences" "Examples cannot close a correspondence." "complete-declared-correspondence-product" "Every support/relation cell is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "target" "target?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumRecords
