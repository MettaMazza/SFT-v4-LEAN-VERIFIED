import SFT.MathematicsTranslation.InterfaceObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Interface

def dimensions (relation : String) : List Dimension := [
  binaryDimension "identity" "identity?" "duplicate-or-anonymous-object" "Duplicate identity destroys custody." "single-owned-mathematical-identity" "The mathematical object has one owner.",
  binaryDimension "interface" "interface?" "untyped-cross-branch-import" "Untyped import confuses structure with meaning." relation "The interface is typed and owned.",
  binaryDimension "orientation" "orientation?" "negative-ownership-scalar" "Negative proof scalars violate the domain." "held-source-target-orientation" "Direction is structural.",
  binaryDimension "enumeration" "enumeration?" "sampled-handoffs" "Samples cannot close the interface grammar." "complete-declared-interface-census" "Every declared handoff is checked.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "single-consumer-only" "One consumer lacks an extension boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Interface
