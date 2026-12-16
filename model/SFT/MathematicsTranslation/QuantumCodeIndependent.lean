import SFT.Host.DecimalText
import SFT.MathematicsTranslation.ReversibleObservations
import SFT.MathematicsTranslation.QuantumCodeWitnesses
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumCodeIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource FormalComputation


def relations : List String := ["logical-class-physical-word-encoding-relation", "source-bound-reversible-encoding-decoding", "complete-generated-error-action-grammar", "code-constraint-comparison-syndrome", "distinct-error-images-or-syndrome-records", "odd-width-label-majority-code", "odd-width-phase-majority-code", "separate-label-phase-and-joint-fault-ledger", "width-three-all-one-fault-census", "width-five-all-two-fault-census", "width-seven-all-three-fault-census", "two-t-plus-one-unbounded-finite-successor", "located-missing-carrier-reconstruction", "located-support-loss-environment-handoff", "relative-phase-fault-and-environment-record", "complete-label-phase-joint-error-support", "commuting-code-constraint-syndrome-correspondence", "separate-label-and-phase-constraint-families", "logical-gauge-syndrome-factor-ledger", "cell-complex-chain-syndrome-correspondence", "finite-surface-cell-check-and-chain-ledger", "outer-inner-codeword-substitution", "code-space-preserving-physical-transformation", "carrierwise-gate-within-block-fault-containment", "data-ancilla-measurement-fault-transcript", "location-fault-order-composable-containment", "complete-fault-subset-logical-failure-census", "joint-cause-multilocation-error-grammar", "outside-code-support-and-located-loss-ledger", "multi-input-check-select-output-transcript", "formal-fault-census-to-measured-threshold-handoff", "thirty-two-obligation-no-omission-ledger"]
def axes (relation : String) : List (String × String) := [("imported-or-partial-code","complete-logical-physical-code-support"), ("imported-recovery-or-threshold",relation), ("sampled-or-independent-only-faults","complete-registered-fault-family"), ("terminal-logical-output-only","complete-syndrome-environment-and-recovery-record"), ("selected-favorable-masks","literal-complete-product"), ("outcome-selected-law","there-is-no-nothing-lineage"), ("preopened-recovery-outcome","post-registry-exact-execution"), ("silent-physical-threshold-export","explicit-formal-physical-threshold-handoff")]
def witness := QuantumCodeWitnesses.component relations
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
   ("unique_survivor_count",.integer (.ofNat 1)),("quantum_coding_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.QuantumCodeIndependent
