import SFT.MathematicsTranslation.ComplexityOperations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.ComplexityForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "input" "canonical complete input carrier?" "ambiguous-or-sampled-input" "Ambiguous or sampled input changes the resource domain." "canonical-complete-input" "Every declared instance and position is retained.",
  binaryDimension "resource" "complete resource ledger?" "single-or-hidden-resource" "A hidden coordinate cannot support a complexity claim." "time-space-depth-width-record-ledger" "Every applicable resource coordinate is retained separately.",
  binaryDimension "relation" "forced complexity relation?" "imported-class-answer" "An imported class result cannot force the law." relation "The relation follows from generated executions and resource traces.",
  binaryDimension "support" "complete branch and instance support?" "selected-favorable-support" "Selected support biases the resource result." "complete-generated-support" "Every generated instance and branch is retained.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-algorithms" "Examples cannot close a complexity family." "literal-complete-product" "Every registered coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Every dependency traces to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-resource-execution" "Resource observations open only after registry freeze.",
  binaryDimension "boundary" "scope and translation boundary?" "unrestricted-export" "A native or finite result cannot silently export beyond its grammar." "depth-certificate-or-explicit-transport" "Depth, family and conventional translation boundaries are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ComplexityForms
