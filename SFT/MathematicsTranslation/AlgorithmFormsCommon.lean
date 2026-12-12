import SFT.MathematicsTranslation.AlgorithmObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.AlgorithmForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "input" "complete mathematical input?" "sampled-or-opaque-input" "A sampled input cannot close algorithm correctness." "complete-generated-input" "Every declared input and relation is retained.",
  binaryDimension "process" "invariant and trace complete?" "output-only-process" "Output alone cannot certify correctness or termination." "invariant-trace-process" "Every transition and invariant is retained.",
  binaryDimension "relation" "forced algorithmic relation?" "imported-algorithm-answer" "An imported algorithm cannot select the law." relation "The relation follows from exact generated organization.",
  binaryDimension "optimality" "complete correctness or guarantee?" "favorable-example" "A favorable example cannot establish correctness." "complete-correctness-ledger" "Every input, witness and adverse case is retained.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-candidates" "Sampling cannot close an algorithm family." "literal-complete-product" "Every registered coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Every dependency traces to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-algorithm-execution" "Exact executions open after registry freeze.",
  binaryDimension "boundary" "scope and approximation boundary?" "unrestricted-library-export" "A mathematical result cannot silently export to all implementations." "successor-certificate-or-explicit-handoff" "The grammar and handoff are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.AlgorithmForms
