import SFT.MathematicsTranslation.SemanticRecordsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.SemanticRecords

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-symbol-support" "Omitted marks or records change semantic distinctions." "complete-symbol-record-support" "Every declared symbol and record is retained.",
  binaryDimension "relation" "relation?" "meaning-from-count-alone" "Count alone cannot determine a referent." relation "The complete generated relation supplies the law.",
  binaryDimension "context" "context?" "context-erased-reference" "Erasing context merges distinguishable interpretations." "context-coordinate-retained" "Every registered context remains explicit.",
  binaryDimension "ownership" "ownership?" "silent-cross-domain-inference" "A silent handoff duplicates or invents a downstream law." "single-owner-explicit-handoff" "Each result has one owner and declared handoffs.",
  binaryDimension "enumeration" "enumeration?" "sampled-semantic-rows" "Examples cannot close the semantic boundary." "complete-declared-semantic-product" "Every declared row is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-handoff" "Extension and its owner are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.SemanticRecords
