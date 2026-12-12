import SFT.MathematicsTranslation.ComputabilityOperations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.ComputabilityForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "domain" "complete description domain?" "sampled-description-domain" "A sampled domain cannot close a computability statement." "complete-generated-domain" "Every declared description is generated exactly once.",
  binaryDimension "execution" "complete execution relation?" "hidden-or-selected-execution" "A hidden path changes recognizability or halting." "complete-trace-execution" "Every lawful execution and terminal or recurrent class is retained.",
  binaryDimension "relation" "forced computability relation?" "imported-theorem-answer" "An imported result cannot select the law." relation "The relation is forced by the generated description and trace support.",
  binaryDimension "self" "self-application custody?" "forbidden-or-hidden-self-input" "Omitting self-input removes the diagonal boundary." "retained-self-description" "Self-description and its complete application trace remain explicit.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-machines" "Examples cannot prove exhaustive computability." "literal-complete-product" "Every registered coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "All dependencies trace to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened answer could choose the survivor." "post-registry-exact-execution" "Independent execution opens after registry freeze.",
  binaryDimension "boundary" "finite or depth-independent boundary?" "unbounded-from-finite-sample" "A finite census cannot imply an unrestricted negative result." "depth-certificate-or-explicit-limit" "The theorem scope or finite boundary is explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ComputabilityForms
