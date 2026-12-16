import SFT.Host.DecimalText
import SFT.MathematicsTranslation.ReversibleObservations
import SFT.MathematicsTranslation.QuantumComplexityWitnesses
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumComplexityIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource FormalComputation


def relations : List String := ["canonical-positive-finite-input-description-width", "separate-gate-count-and-causal-depth", "complete-live-support-and-description-ledger", "separate-ancilla-observation-record-costs", "registered-reversible-query-count", "transmitted-distinction-and-shared-record-ledger", "resource-bounded-accept-reject-support", "exact-favorable-support-ratio-boundary", "complete-support-correct-decision", "one-class-complete-other-class-bounded-support", "existential-accepting-branch-on-deterministic-support", "positive-finite-polynomial-resource-envelope", "existential-witness-complete-verification-census", "round-challenge-response-decision-ledger", "maximum-live-support-record-width", "work-depth-width-support-vector", "single-generator-for-every-input-size", "semantics-resource-preserving-problem-map", "complete-distinguishability-adversary-ledger", "exact-degree-query-trace-correspondence", "same-trace-classical-simulation-vector", "same-problem-strict-resource-separation", "exact-generated-case-weight-ledger", "input-size-parameter-resource-slices", "least-complete-machine-description", "twenty-six-obligation-no-omission-ledger"]
def axes (relation : String) : List (String × String) := [("ambiguous-or-mismatched-size","canonical-input-and-promise-size"), ("imported-class-or-bound",relation), ("partial-cost-coordinate","complete-time-space-query-depth-record-vector"), ("different-problem-or-observation","same-problem-same-observation-comparison"), ("sampled-favorable-cases","literal-complete-product"), ("outcome-selected-law","there-is-no-nothing-lineage"), ("preopened-complexity-outcome","post-registry-exact-execution"), ("silent-asymptotic-or-physical-export","explicit-finite-asymptotic-and-physical-handoff")]
def witness := QuantumComplexityWitnesses.component relations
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
   ("unique_survivor_count",.integer (.ofNat 1)),("quantum_complexity_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.QuantumComplexityIndependent
