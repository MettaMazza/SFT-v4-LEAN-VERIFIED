import SFT.MathematicsTranslation.MathHandoffObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.MathHandoff

def dimensions (relation : String) : List Dimension := [
  binaryDimension "ownership" "ownership?" "duplicated-or-transferred-owner" "Duplicated ownership destroys lineage." "single-mathematics-owner" "The exact structure has one owner.",
  binaryDimension "handoff" "handoff?" "untyped-downstream-import" "Untyped import confuses structure and meaning." relation "The handoff has an exact role and boundary.",
  binaryDimension "measurement" "measurement?" "measurement-as-math-premise" "Measurement cannot select mathematical structure." "empirical-owner-post-seal-measurement" "The empirical owner opens the target after seal.",
  binaryDimension "enumeration" "enumeration?" "sampled-interfaces" "Samples cannot close the handoff grammar." "complete-frozen-handoff-census" "Every registered handoff is checked.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "correspondence" "correspondence?" "conventional-model-premise" "A conventional model cannot select SFT law." "explicit-comparison-boundary" "Conventional terms are translations only.",
  binaryDimension "authority" "authority?" "mutable-authority" "Mutable authority invalidates the result." "unchanged-sealed-authority" "Both protected seals remain unchanged.",
  binaryDimension "extension" "extension?" "permanent-lock-or-fit" "Permanent closure or fit violates the method." "dated-complete-lawful-extension" "Completion remains extension-open."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.MathHandoff
