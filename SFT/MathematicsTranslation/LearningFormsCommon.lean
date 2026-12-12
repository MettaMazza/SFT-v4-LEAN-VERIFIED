import SFT.MathematicsTranslation.LearningObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.LearningForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "data" "complete example and target identity?" "sampled-or-unidentified-data" "Unidentified rows cannot support learning custody." "complete-example-target-ledger" "Every example, feature and target is retained.",
  binaryDimension "learner" "complete hypothesis and update process?" "opaque-pretrained-or-hidden-learner" "An opaque learner cannot establish a forced law." "complete-hypothesis-update-process" "Every hypothesis and update is generated.",
  binaryDimension "relation" "forced learning relation?" "imported-learning-answer" "An imported model cannot select the law." relation "The relation follows from exact generated supports.",
  binaryDimension "evaluation" "complete held-out and adverse evaluation?" "training-only-success" "Training success alone cannot establish learning." "complete-held-out-adverse-ledger" "Every favorable and adverse evaluation row is retained.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-hypotheses" "Sampling cannot close a learning family." "literal-complete-product" "Every registered coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Every dependency traces to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-learning-execution" "Execution opens only after registry freeze.",
  binaryDimension "boundary" "support, shift and application boundary?" "unrestricted-intelligence-export" "A finite learner cannot silently export to general intelligence." "declared-support-shift-application-boundary" "Every transport and application boundary is explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.LearningForms
