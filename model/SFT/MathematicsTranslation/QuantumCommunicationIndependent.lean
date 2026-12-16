import SFT.Host.DecimalText
import SFT.MathematicsTranslation.ReversibleObservations
import SFT.MathematicsTranslation.QuantumCommunicationWitnesses
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumCommunicationIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource FormalComputation


def relations : List String := ["complete-source-image-environment-relation", "causal-relation-composition-with-memory-record", "distinguished-message-class-channel-coding", "word-phase-joint-record-transfer", "shared-nonfactorable-support-assisted-channel", "joint-observation-record-controlled-reconstruction", "four-message-joint-support-encoding", "remote-marginal-invariance-without-record-transfer", "maximum-distinguishable-support-per-use", "receiver-environment-distinction-ledger", "postprocessing-cannot-reopen-closed-distinction", "source-image-error-environment-custody", "link-support-joint-observation-outer-repartition", "link-generation-filtering-swapping-resource-chain", "typed-node-link-support-graph", "partial-order-event-and-message-ledger", "complete-path-link-resource-selection", "prepare-observe-sift-test-key-transcript", "message-tag-channel-verification-ledger", "authorized-subset-reconstruction-forbidden-subset-closure", "formal-transcript-to-physical-test-handoff", "adversary-action-resource-view-ledger", "classical-scheme-quantum-adversary-reduction-interface", "twenty-four-obligation-no-omission-ledger"]
def axes (relation : String) : List (String × String) := [("partial-or-opaque-channel","complete-source-image-environment-relation"), ("imported-protocol-or-security-answer",relation), ("terminal-message-only","complete-causal-message-and-record-transcript"), ("hidden-shared-or-adversary-resource","complete-link-round-support-and-adversary-ledger"), ("selected-favorable-cases","literal-complete-product"), ("outcome-selected-law","there-is-no-nothing-lineage"), ("preopened-communication-outcome","post-registry-exact-execution"), ("silent-security-or-physical-export","explicit-formal-security-and-physical-handoff")]
def witness := QuantumCommunicationWitnesses.component relations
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
   ("unique_survivor_count",.integer (.ofNat 1)),("quantum_communication_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.QuantumCommunicationIndependent
