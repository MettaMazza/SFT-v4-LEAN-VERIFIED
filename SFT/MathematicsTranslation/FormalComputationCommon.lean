import SFT.MathematicsTranslation.FormalComputationObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.FormalComputation

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "complete configuration carrier?" "partial-carrier" "A partial carrier omits a generated state, word or focus." "complete-canonical-carrier" "Every declared configuration coordinate is retained.",
  binaryDimension "transition" "source-complete lawful transition?" "hidden-or-selected-transition" "A hidden or selected step changes the operational relation." "source-bound-complete-transition" "Every lawful source image is retained.",
  binaryDimension "relation" "forced formal relation?" "imported-model-answer" "An imported computational answer cannot force the law." relation "The relation is reconstructed from generated Fold states and traces.",
  binaryDimension "trace" "complete trace custody?" "terminal-only-output" "A terminal output alone closes execution distinctions." "complete-step-trace" "Every intermediate configuration and outcome class is retained.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-examples" "Examples cannot close a formal computation family." "literal-complete-product" "Every registered coordinate combination is generated exactly once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Dependencies retain a complete chain to the root theorem.",
  binaryDimension "observation" "post-registry observation?" "preopened-target" "A preopened result could choose the survivor." "post-registry-exact-execution" "Exact execution opens only after target identity freeze.",
  binaryDimension "extension" "successor-general boundary?" "fit-exception-rule" "An exception adds a free choice." "finite-successor-or-explicit-boundary" "The base, successor and ownership boundary are declared."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.FormalComputation
