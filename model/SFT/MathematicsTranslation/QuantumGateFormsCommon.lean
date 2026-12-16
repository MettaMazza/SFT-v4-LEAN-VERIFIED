import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.QuantumGateOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumGateForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "Which support coordinate preserves the quantum obligation?" "partial-or-aliased-gate-support" "partial-or-aliased-gate-support removes the required exact support structure." "complete-canonical-gate-support" "complete-canonical-gate-support retains the required exact support structure.",
  binaryDimension "transformation" "Which transformation coordinate preserves the quantum obligation?" "imported-matrix-or-circuit-answer" "imported-matrix-or-circuit-answer removes the required exact transformation structure." relation (relation ++ " retains the required exact transformation structure."),
  binaryDimension "semantics" "Which semantics coordinate preserves the quantum obligation?" "terminal-value-only" "terminal-value-only removes the required exact semantics structure." "complete-branchwise-phase-and-record-map" "complete-branchwise-phase-and-record-map retains the required exact semantics structure.",
  binaryDimension "inverse" "Which inverse coordinate preserves the quantum obligation?" "discarded-predecessor" "discarded-predecessor removes the required exact inverse structure." "exact-inverse-and-uncomputation-trace" "exact-inverse-and-uncomputation-trace retains the required exact inverse structure.",
  binaryDimension "enumeration" "Which enumeration coordinate preserves the quantum obligation?" "sampled-circuit-cases" "sampled-circuit-cases removes the required exact enumeration structure." "literal-complete-product" "literal-complete-product retains the required exact enumeration structure.",
  binaryDimension "provenance" "Which provenance coordinate preserves the quantum obligation?" "outcome-selected-law" "outcome-selected-law removes the required exact provenance structure." "there-is-no-nothing-lineage" "there-is-no-nothing-lineage retains the required exact provenance structure.",
  binaryDimension "observation" "Which observation coordinate preserves the quantum obligation?" "preopened-circuit-outcome" "preopened-circuit-outcome removes the required exact observation structure." "post-registry-exact-execution" "post-registry-exact-execution retains the required exact observation structure.",
  binaryDimension "boundary" "Which boundary coordinate preserves the quantum obligation?" "silent-physical-export" "silent-physical-export removes the required exact boundary structure." "explicit-formal-physical-handoff" "explicit-formal-physical-handoff retains the required exact boundary structure."]
def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← ReversibleKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.QuantumGateForms
