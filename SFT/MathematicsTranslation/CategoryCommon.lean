import SFT.MathematicsTranslation.CategoryObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Category

def dimensions (relation : String) : List Dimension := [
  binaryDimension "typing" "typing?" "untyped-carriers" "Untyped carriers lose composition boundaries." "generated-source-target-types" "Every carrier and arrow boundary is retained.",
  binaryDimension "composition" "composition?" "imported-universal-answer" "An imported answer cannot select the law." relation "The relation follows from complete typed composition.",
  binaryDimension "orientation" "orientation?" "negative-arrow-scalar" "Negative proof scalars violate the domain." "held-opposed-arrow-orientation" "Arrow direction is structural.",
  binaryDimension "enumeration" "enumeration?" "sampled-diagrams" "Samples cannot close a universal claim." "complete-declared-diagram-census" "Every declared object, arrow and diagram is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-arity-only" "One arity lacks a successor boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Category
