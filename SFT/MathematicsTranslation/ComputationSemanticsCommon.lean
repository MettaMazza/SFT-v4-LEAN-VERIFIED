import SFT.MathematicsTranslation.SemanticsObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.ComputationSemantics

def dimensions (relation : String) : List Dimension := [
  binaryDimension "syntax" "complete well-formed syntax?" "partial-or-ill-scoped-term" "Ill-scoped syntax cannot carry semantics." "complete-well-formed-term" "Every constructor, child and binder is retained.",
  binaryDimension "semantics" "complete evaluation relation?" "output-only-or-hidden-step" "A terminal output alone cannot prove semantics." "complete-operational-and-compositional-trace" "Every premise and transition is retained.",
  binaryDimension "relation" "forced semantic relation?" "imported-language-answer" "An imported semantics cannot select the law." relation "The relation follows from generated syntax and traces.",
  binaryDimension "proof" "complete judgment certificate?" "trusted-producer-claim" "Trust cannot replace a proof object." "independently-checkable-judgment" "Every claimed type, equivalence and correctness result is reconstructible.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-programs" "Examples cannot close programming theory." "literal-complete-product" "Every registered coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Every dependency traces to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-program-execution" "Execution opens only after registry freeze.",
  binaryDimension "boundary" "language and implementation boundary?" "unrestricted-language-export" "A result cannot silently export to all languages." "declared-language-or-explicit-translation" "The syntax, semantics and translation scope are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ComputationSemantics
