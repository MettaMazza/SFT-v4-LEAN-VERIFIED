import SFT.Host.DecimalText
import SFT.MathematicsTranslation.AlgebraObservations
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AlgebraIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource Algebra

set_option genInjectivity false in
inductive Tree where
 | leaf (n : Nat)
 | pair (l r : Tree)
theorem Tree.pair.inj {a b c d} (h : Tree.pair a b = Tree.pair c d) : a = c ∧ b = d := by
 cases h
 exact ⟨rfl,rfl⟩
theorem Tree.pair.inj_iff {a b c d} : Tree.pair a b = Tree.pair c d ↔ a = c ∧ b = d :=
 ⟨Tree.pair.inj, fun ⟨e,f⟩ => by cases e; cases f; rfl⟩
theorem Tree.leaf.inj {a b} (h : Tree.leaf a = Tree.leaf b) : a = b := by cases h; rfl
theorem Tree.leaf.inj_iff {a b} : Tree.leaf a = Tree.leaf b ↔ a = b := ⟨Tree.leaf.inj,congrArg _⟩
def flatten : Tree → List Nat
 | .leaf n => [n]
 | .pair l r => flatten l ++ flatten r
def witness : Nat → Bool
 | 5 => (permutations carrier).eraseDups.length == 6
 | 6 => (cosets 4 2).length == 2
 | 7 => triples (List.range 3) (leftDist 3)
 | 12 => (cosets 6 3).length == 3
 | 13 => ([2,2] : List Nat).reverse == [2,2] && add [1,0].reverse [1,0] == [1,1]
 | 16 =>
   let l := flatten (.pair (.pair (.leaf 1) (.leaf 2)) (.pair (.leaf 3) (.leaf 4)))
   let r := flatten (.pair (.leaf 1) (.pair (.leaf 2) (.pair (.leaf 3) (.leaf 4))))
   l == r && r == [1,2,3,4]
 | i => observation i

def relations : List String := ["closed-generated-binary-operation", "complete-associativity-census", "unique-two-sided-identity", "held-reversal-to-identity", "reversible-carrier-action", "normal-coset-equivalence", "dual-operation-distribution", "nonabsence-product-retention", "unique-nonabsence-division", "compatible-scalar-carrier-action", "bilinear-internal-product", "absorbing-substructure-quotient", "invariant-action-components", "image-kernel-equality", "signature-wide-identity-census", "typed-substitution-association"]
def axes (relation : String) : List (String × String) := [("unclosed-support","complete-generated-support"), ("imported-operation-laws",relation), ("unwitnessed-special-element","witnessed-identity-or-absence"), ("selected-tuples","complete-operation-tuple-census"), ("outcome-selected","root-bound-forward-forcing"), ("preopened-result","post-registry-exact-observation"), ("fixed-table-only","finite-successor-certificate"), ("fit-exception-extra-rule","dated-complete-no-extra-rule")]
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
   ("unique_survivor_count",.integer (.ofNat 1)),("complete_algebra_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.AlgebraIndependent
