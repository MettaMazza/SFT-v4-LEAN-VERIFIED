import SFT.MathematicsTranslation.ScientificObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.ScientificForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "representation" "exact value or explicit enclosure?" "opaque-floating-output" "An opaque output cannot establish numerical custody." "exact-rational-or-symbolic-enclosure" "Every value and bound is retained.",
  binaryDimension "process" "complete numerical trace and error ledger?" "output-only-calculation" "Output alone cannot establish stability." "complete-trace-error-ledger" "Every operation and error is retained.",
  binaryDimension "relation" "forced scientific-computation relation?" "imported-numerical-answer" "An imported method cannot select the law." relation "The relation follows from exact generated organization.",
  binaryDimension "validation" "verification and observation custody?" "favorable-simulation" "One favorable run cannot validate a model." "complete-verification-validation-ledger" "Code, equations and observations remain distinct.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-inputs" "Sampling cannot close a method family." "literal-complete-product" "Every coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Every dependency traces to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-scientific-execution" "Execution opens only after registry freeze.",
  binaryDimension "boundary" "model, mesh and data boundary explicit?" "unrestricted-model-export" "A finite computation cannot silently export." "declared-model-mesh-data-boundary" "Every model and transport boundary is explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ScientificForms
