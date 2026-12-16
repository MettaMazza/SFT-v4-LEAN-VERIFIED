import SFT.Host.DecimalText
import SFT.MathematicsTranslation.ReversibleObservations
import SFT.MathematicsTranslation.QuantumAlgorithmWitnesses
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumAlgorithmIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource FormalComputation


def relations : List String := ["input-promise-process-output-proof-trace", "source-retaining-reversible-query-extension", "control-conditioned-relative-phase-return", "finite-period-support-phase-reindexing", "finite-period-phase-label-recovery", "least-positive-support-recurrence", "constant-versus-balanced-complete-function-census", "paired-input-hidden-translation-census", "period-to-positive-divisor-reduction", "marked-support-phase-reflection-path-amplification", "marked-support-cardinality-from-phase-period", "support-ratio-rational-enclosure", "vertex-edge-phase-reversible-walk", "marked-vertex-walk-observation", "finite-exact-relation-solution-support", "recurrent-mode-phase-period-recovery", "registered-local-generator-word-interface", "ordered-local-generator-product-with-enclosure", "complete-candidate-order-and-minimum-custody", "generated-control-grammar-without-fitting", "finite-generated-state-path-correspondence", "deterministic-complete-output-support-and-counts", "occupation-word-permutation-path-census", "complete-coset-equality-and-phase-census", "reversible-subproblem-recurrence-ledger", "complete-branch-execution-single-observation-boundary", "separate-classical-quantum-resource-ledger", "same-problem-resource-vector-comparison", "constructive-upper-and-adversary-lower-witnesses", "thirty-obligation-no-omission-ledger"]
def axes (relation : String) : List (String × String) := [("imported-or-underspecified-problem","complete-registered-input-and-promise-grammar"), ("imported-quantum-answer",relation), ("sampled-or-terminal-only-run","complete-branchwise-reversible-trace"), ("partial-or-unmatched-cost","same-problem-complete-resource-ledger"), ("selected-favorable-cases","literal-complete-product"), ("outcome-selected-law","there-is-no-nothing-lineage"), ("preopened-algorithm-outcome","post-registry-exact-execution"), ("silent-physical-or-speedup-export","explicit-formal-physical-and-comparison-handoff")]
def witness := QuantumAlgorithmWitnesses.component relations
def surface (relation : String) : List String × String :=
 let ds := axes relation
 let forms := ds.foldl (fun acc p => acc.flatMap fun xs => [xs ++ [p.1],xs ++ [p.2]]) ([[]] : List (List String))
 (forms.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (ds.map Prod.snd))

-- Python dictionary construction retains the last decision for each key.
def put (ds : List (String × Bool)) (k : String) (b : Bool) :=
 (k,b) :: ds.filter (fun p => p.1 != k)

def reconstruct (cid : String) (sealedDoc : Value) : Except String (Value × Nat) := do
 let some i := SFT.Host.DecimalText.parse (((SFT.Host.Text.chars cid).reverse.takeWhile (· != '-')).reverse) | throw "invalid claim suffix"
 let some relation := (relations.drop (if i == 0 then relations.length-1 else i-1)).head? | throw "relation index out of range"
 let (ids,survivor) := surface relation
 let received ← (← rows (← field sealedDoc "census") "candidates").mapM fun r => str r "candidate_id"
 let mut decisions : List (String × Bool) := []
 for r in ← rows sealedDoc "decisions" do
  decisions := put decisions (← str r "candidate_id") (truthy (← field r "survives"))
 let expected := ids.foldl (fun ds k => put ds k (k == survivor)) []
 let unique := (expected.filter Prod.snd).length
 let equal := decisions.length == expected.length && expected.all fun p => decisions.contains p
 let cs ← rows sealedDoc "controls"
 let mut good := true
 for c in cs do
  if good then good := truthy (← field c "passed")
 let scope ← str (← field sealedDoc "closure") "scope"
 let w := witness i
 let passed := received == ids && received.length == received.eraseDups.length && received.length == 256 &&
   equal && unique == 1 && cs.length == 4 && good && scope == "depth_independent" && w
 let cert := Value.object [("candidate_count",.integer (.ofNat 256)),
   ("unique_survivor_count",.integer (.ofNat 1)),("quantum_algorithm_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.QuantumAlgorithmIndependent
