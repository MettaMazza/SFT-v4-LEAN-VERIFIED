import SFT.MathematicsTranslation.RepresentationObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.Representation

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "partial-or-duplicated-carrier" "A partial or duplicated carrier changes the representation support." "complete-canonical-carrier" "Every generated source form occurs exactly once.",
  binaryDimension "identity" "identity?" "presentation-token-identity" "A presentation token may alias a distinct source form." "construction-and-label-identity" "Construction provenance and held label retain exact identity.",
  binaryDimension "relation" "relation?" "imported-representation-answer" "An imported answer cannot force the information law." relation "The registered relation follows from the complete generated support.",
  binaryDimension "parsing" "parsing?" "selected-or-hidden-parse" "Selecting one parse erases admissible alternatives." "complete-boundary-aware-parse" "Every lawful parse and boundary is retained.",
  binaryDimension "enumeration" "enumeration?" "sampled-forms" "Examples cannot close a complete representation claim." "complete-declared-product" "Every declared coordinate combination is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forward forcing." "root-bound-forward-forcing" "The derivation retains its chain to the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-observation" "Observation opens only after the value-free registry is frozen.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception introduces a choice or fitted parameter." "finite-successor-or-explicit-boundary" "Finite extension and its exact boundary are declared without an extra rule."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Representation
