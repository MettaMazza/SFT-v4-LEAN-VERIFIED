import SFT.MathematicsTranslation.RelationalSupportObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.RelationalSupport

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-joint-support" "Missing rows change every relational conclusion." "complete-canonical-joint-support" "Every joint row and projection is retained.",
  binaryDimension "relation" "relation?" "imported-or-scalar-relation" "An imported scalar hides constituent distinctions." relation "The generated relation supplies the law.",
  binaryDimension "condition" "condition?" "implicit-or-probabilistic-condition" "An implicit condition can select a result." "explicit-held-condition-record" "Every restriction is held in the trace.",
  binaryDimension "decomposition" "decomposition?" "chosen-information-allocation" "A chosen allocation imports a parameter." "complete-typed-distinction-ledger" "Shared, unique and closed distinctions remain separate.",
  binaryDimension "enumeration" "enumeration?" "sampled-relational-forms" "Examples cannot close a relation law." "complete-declared-relational-product" "Every declared joint and conditional form is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "target" "target?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.RelationalSupport
