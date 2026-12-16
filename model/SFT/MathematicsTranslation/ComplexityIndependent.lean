import SFT.Host.DecimalText
import SFT.MathematicsTranslation.ComplexityWitnesses
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ComplexityIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource FormalComputation


def relations : List String := ["canonical-generated-input-size", "exact-transition-trace-time", "maximum-retained-configuration-space", "strict-resource-successor-hierarchy", "complete-deterministic-branch-product", "trace-bound-certificate-resource", "native-trace-certificate-equality", "total-bidirectional-resource-transport", "terminal-verdict-complement", "depth-first-alternation-space", "complete-branching-support-succession", "generated-family-uniformity-record", "circuit-resource-vector", "trace-preserving-graph-model-translation", "layered-work-depth-ledger", "transcript-distinguishability-resource", "leaf-distinguishability-query-bound", "exact-branch-ledger-randomness", "branch-invariant-canonical-selection", "exact-accepting-branch-count", "resource-preserving-reduction-closure", "attained-execution-upper-bound", "unresolved-input-pair-lower-bound", "native-fold-edge-circuit-lower-bound", "complete-instance-resource-distribution", "exact-candidate-optimum-part", "input-parameter-resource-pair", "equivalent-bounded-kernel-reconstruction", "prefix-complete-aggregate-ledger", "prefix-decision-offline-comparison", "fixed-grammar-least-description", "predecessor-record-reversible-resource", "thirty-three-obligation-no-omission-ledger"]
def axes (relation : String) : List (String × String) := [("ambiguous-or-sampled-input","canonical-complete-input"), ("single-or-hidden-resource","time-space-depth-width-record-ledger"), ("imported-class-answer",relation), ("selected-favorable-support","complete-generated-support"), ("sampled-algorithms","literal-complete-product"), ("outcome-selected","there-is-no-nothing-lineage"), ("preopened-target","post-registry-exact-resource-execution"), ("unrestricted-export","depth-certificate-or-explicit-transport")]
def witness (i : Nat) := if i==33 then relations.length==33 && (List.range' 1 32).all ComplexityWitnesses.component else ComplexityWitnesses.component i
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
   ("unique_survivor_count",.integer (.ofNat 1)),("complexity_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.ComplexityIndependent
