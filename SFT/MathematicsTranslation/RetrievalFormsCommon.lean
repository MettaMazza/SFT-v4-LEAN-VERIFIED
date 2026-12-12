import SFT.MathematicsTranslation.RetrievalFormsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.RetrievalForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-record-support" "Missing records change retrieval results." "complete-source-record-support" "Every source record and key is retained.",
  binaryDimension "relation" "relation?" "opaque-or-imported-index" "An opaque index cannot prove membership." relation "The complete generated relation supplies the law.",
  binaryDimension "query" "query?" "post-result-query-choice" "A chosen query can select a result." "preregistered-query-observation" "The query and operators are frozen.",
  binaryDimension "ordering" "ordering?" "silent-total-order" "A silent total order erases ties and incomparability." "exact-order-class-custody" "Every comparison class is retained.",
  binaryDimension "enumeration" "enumeration?" "sampled-index-rows" "Examples cannot close retrieval." "complete-declared-retrieval-product" "Every key, location and result row is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.RetrievalForms
