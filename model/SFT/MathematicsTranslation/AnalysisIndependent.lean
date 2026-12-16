import SFT.Host.DecimalText
import SFT.MathematicsTranslation.AnalysisObservations
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AnalysisIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource Analysis

def witness := Analysis.independentWitness

def relations : List String := ["nested-sequence-enclosure", "tail-pair-distance-bound", "nested-carrier-intersection-certificate", "partial-sum-remainder-ledger", "coefficient-term-tail-custody", "finite-function-value-carrier", "exact-size-separation-relations", "finite-operator-bound-image-custody", "held-opposed-harmonic-components", "exact-transform-reconstruction", "complete-shift-pair-accumulation", "orthogonal-coordinate-reconstruction", "exact-test-function-pairing", "exact-contraction-fixed-carrier", "period-four-held-phase-pair", "positive-invariant-weight-ledger"]
def axes (relation : String) : List (String × String) := [("lost-analytic-carriers","complete-generated-support"), ("imported-analysis-answer",relation), ("imaginary-or-negative-scalar","held-opposed-phase-structure"), ("selected-truncations","complete-declared-truncation-census"), ("outcome-selected","root-bound-forward-forcing"), ("preopened-result","post-registry-exact-observation"), ("fixed-support-only","finite-support-successor-certificate"), ("fit-exception-extra-rule","dated-complete-no-extra-rule")]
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
   ("unique_survivor_count",.integer (.ofNat 1)),("complete_analysis_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.AnalysisIndependent
