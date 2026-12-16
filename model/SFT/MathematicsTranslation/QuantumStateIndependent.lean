import SFT.Host.DecimalText
import SFT.MathematicsTranslation.ReversibleObservations
import SFT.MathematicsTranslation.QuantumStateWitnesses
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumStateIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource FormalComputation


def relations : List String := ["one-fold-distinction-two-fibre-labels", "positive-finite-cartesian-word-support", "canonical-word-phase-record-ledger", "source-bound-preparation-trace", "cartesian-product-with-exact-factor-recovery", "joint-words-and-projected-support", "support-versus-preparation-record-class", "complete-word-support-with-held-phases", "period-two-held-relative-phase-relation", "common-phase-action-preserves-relations", "period-two-phase-action-and-inverse", "same-and-distinct-phase-predecessor-merge", "many-predecessor-one-image-phase-ledger", "path-record-retains-distinguishability", "noncartesian-bipartite-joint-support", "nonfactorable-multipartite-joint-support", "complete-partition-factorability-census", "joint-observation-repartitions-outer-support", "joint-support-shareability-census", "preparation-record-extension", "projected-observation-with-joint-custody", "complete-partition-observation", "retained-outcome-class-repeatability", "observation-order-record-comparison", "reversible-question-record-then-read", "unknown-joint-state-copy-impossibility", "reversible-deletion-requires-record", "twenty-eight-obligation-no-omission-ledger"]
def axes (relation : String) : List (String × String) := [("sampled-or-aliased-support","complete-canonical-word-support"), ("imported-vector-composition",relation), ("numeric-complex-amplitude-premise","held-relative-phase-ledger"), ("terminal-outcome-only","complete-source-and-observation-record"), ("selected-state-examples","literal-complete-product"), ("outcome-selected-law","there-is-no-nothing-lineage"), ("preopened-state-outcome","post-registry-exact-execution"), ("silent-physical-export","explicit-formal-physical-handoff")]
def witness := QuantumStateWitnesses.component relations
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
   ("unique_survivor_count",.integer (.ofNat 1)),("quantum_state_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.QuantumStateIndependent
