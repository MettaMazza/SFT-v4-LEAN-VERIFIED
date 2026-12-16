import SFT.Host.DecimalText
import SFT.MathematicsTranslation.RelationalSupportReconstruction
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.RelationalSupportIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource RelationalSupport


def relations : List String := ["complete-ordered-joint-support", "held-condition-support-restriction", "shared-determination-class-ledger", "joint-as-marginal-conditional-composition", "image-distinction-monotonicity", "held-condition-product-factorization", "recoverable-common-class", "ordered-causal-distinction-ledger", "three-way-shared-closure-ledger", "joint-versus-marginal-product-ledger", "typed-shared-unique-synergy-ledger", "complete-directed-path-custody", "bijection-invariant-relative-support", "fourteen-relational-obligation-ledger"]
def axes (relation : String) : List (String × String) := [("partial-joint-support","complete-canonical-joint-support"), ("imported-or-scalar-relation",relation), ("implicit-or-probabilistic-condition","explicit-held-condition-record"), ("chosen-information-allocation","complete-typed-distinction-ledger"), ("sampled-relational-forms","complete-declared-relational-product"), ("outcome-selected","root-bound-forward-forcing"), ("preopened-target","post-registry-exact-observation"), ("fit-exception-extra-rule","finite-successor-or-explicit-boundary")]
def witness (i : Nat) := (i != 14 || relations.length == 14) && RelationalSupportReconstruction.component i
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
   ("unique_survivor_count",.integer (.ofNat 1)),("complete_relational_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.RelationalSupportIndependent
