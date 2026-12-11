import SFT.MathematicsTranslation.SymbolicObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Symbolic

def dimensions (relation : String) : List Dimension := [
  binaryDimension "syntax" "syntax?" "opaque-expression-object" "Opaque syntax loses exact identity." "generated-canonical-syntax" "Every node and binding is retained.",
  binaryDimension "symbolic-law" "symbolic-law?" "imported-symbolic-answer" "An imported answer cannot select the law." relation "The relation follows from complete exact rewriting.",
  binaryDimension "orientation" "orientation?" "negative-coefficient-shortcut" "Negative proof scalars violate the domain." "held-opposed-symbolic-orientation" "Opposition is a structural label.",
  binaryDimension "enumeration" "enumeration?" "sampled-rewrites" "Samples cannot close the rewrite grammar." "complete-declared-rewrite-census" "Every declared path is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "single-depth-only" "One depth lacks a successor boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Symbolic
