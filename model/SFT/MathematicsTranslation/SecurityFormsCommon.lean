import SFT.MathematicsTranslation.SecurityObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.SecurityForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "adversary" "complete adversary and view?" "implicit-or-unbounded-adversary" "An implicit adversary makes security undefined." "complete-adversary-view" "Every capability and observation is retained.",
  binaryDimension "resources" "exact resource and success ledger?" "hidden-resource-or-success" "Hidden resources cannot support a security bound." "exact-resource-success-ledger" "Every query, step and success event is declared.",
  binaryDimension "relation" "forced security relation?" "imported-security-answer" "An imported primitive claim cannot select the law." relation "The relation follows from complete generated views.",
  binaryDimension "falsification" "complete attacks and controls?" "favorable-protocol-run" "One favorable run cannot establish security." "complete-adversarial-control-support" "Every registered attack and adverse view is retained.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-adversaries" "Sampled attacks cannot close security." "literal-complete-product" "Every registered coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Every dependency traces to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-security-execution" "Execution opens only after registry freeze.",
  binaryDimension "boundary" "scheme, adversary and implementation boundary?" "unrestricted-security-export" "A bounded result cannot silently become practical security." "declared-scheme-adversary-handoff-boundary" "Every transport and leakage boundary is explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.SecurityForms
