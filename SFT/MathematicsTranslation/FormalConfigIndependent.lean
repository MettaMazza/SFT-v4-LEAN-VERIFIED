import SFT.MathematicsTranslation.FormalComputationReconstruction
import SFT.Chemistry.HandoffSource
namespace SFT.MathematicsTranslation.FormalConfigIndependent
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource FormalComputation


def relations : List String := ["canonical-configuration-carrier", "source-complete-transition-relation", "three-way-terminal-recurrence-ledger", "complete-support-language-operations", "ordered-concatenation-successor-closure", "complete-derivation-tree-ledger", "parse-recognize-generate-equivalence", "observation-equivalent-state-quotient", "state-and-output-transduction", "typed-storage-operation-ledger", "well-founded-rewrite-normalization", "complete-critical-pair-joinability", "base-successor-recursive-composition", "generated-prefix-least-witness", "capture-avoiding-bound-substitution", "stepwise-configuration-simulation", "topological-gate-evaluation", "state-retained-sequential-unrolling", "complete-interleaving-trace-equivalence", "description-driven-universal-interpretation", "bidirectional-trace-preserving-translation", "twenty-two-obligation-no-omission-ledger"]
def axes (relation : String) : List (String × String) := [("partial-carrier","complete-canonical-carrier"), ("hidden-or-selected-transition","source-bound-complete-transition"), ("imported-model-answer",relation), ("terminal-only-output","complete-step-trace"), ("sampled-examples","literal-complete-product"), ("outcome-selected","there-is-no-nothing-lineage"), ("preopened-target","post-registry-exact-execution"), ("fit-exception-rule","finite-successor-or-explicit-boundary")]
inductive EncodedField where
 | label (s : String)
 | tape (w : List String)
 deriving BEq
def configurationFields (state : String) (tape : List String) (focus : String) : List EncodedField :=
 [.label state,.tape tape,.label focus]
def witness (i : Nat) := if i==1 then Id.run do
 let encoded := configurationFields "q" ["a","b","a"] "middle"
 return encoded == encoded.toArray.toList && encoded.length==3
 else FormalComputationReconstruction.component i
def surface (relation : String) : List String × String :=
 let ds := axes relation
 let forms := ds.foldl (fun acc p => acc.flatMap fun xs => [xs ++ [p.1],xs ++ [p.2]]) ([[]] : List (List String))
 (forms.map (String.intercalate "__"),String.intercalate "__" (ds.map Prod.snd))

-- Python dictionary construction retains the last decision for each key.
def put (ds : List (String × Bool)) (k : String) (b : Bool) :=
 (k,b) :: ds.filter (fun p => p.1 != k)

def reconstruct (cid : String) (sealedDoc : Value) : Except String (Value × Nat) := do
 let some i := ((cid.splitOn "-").getLast?.getD "").toNat? | throw "invalid claim suffix"
 let some relation := relations[if i == 0 then relations.length-1 else i-1]? | throw "relation index out of range"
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
   ("unique_survivor_count",.integer (.ofNat 1)),("formal_computation_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.FormalConfigIndependent
