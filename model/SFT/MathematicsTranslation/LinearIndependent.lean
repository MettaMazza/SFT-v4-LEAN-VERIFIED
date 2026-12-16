import SFT.Host.DecimalText
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.LinearIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

abbrev Matrix := List (List Nat)
def mv (m : Matrix) (v : List Nat) :=
 m.map fun r => ((r.zip v).map fun (x,y) => x*y).sum
private def indexValue {α : Type} (xs : List α) (i : Nat) : Except String α :=
  (xs.drop i).head?.elim (.error "IndexError") .ok

def matmul (a b : Matrix) : Except String Matrix := do
  let mut product := []
  for row in a do
    let first ← indexValue b 0
    let mut cells := []
    for j in List.range first.length do
      let mut cell := 0
      for (right,k) in b.zipIdx do
        let x ← indexValue row k
        let y ← indexValue right j
        cell := cell + x*y
      cells := cell :: cells
    product := cells.reverse :: product
  return product.reverse

def rank2 (m : Matrix) : Except String Nat := do
  let mut rows := m
  let mut rank := 0
  let first ← indexValue rows 0
  for c in List.range first.length do
    let pivot ← (List.range' rank (rows.length-rank)).findM? fun i => do
      let row ← indexValue rows i
      return (← indexValue row c) % 2 == 1
    let some p := pivot | continue
    let old ← indexValue rows rank
    let chosen ← indexValue rows p
    rows := (rows.set rank chosen).set p old
    for i in List.range rows.length do
      if i != rank then
        let row ← indexValue rows i
        if (← indexValue row c) % 2 == 1 then
          rows := rows.set i ((row.zip chosen).map fun (x,y) => (x+y)%2)
    rank := rank+1
  return rank

def witness : Nat → Bool
 | 1 => (([1,2,3].zip [2,1,1]).map fun (x,y) => x+y) == [3,3,4]
 | 2 => (matmul [[2,0],[0,3]] [[1,1],[1,0]]).toOption == some [[2,2],[3,0]]
 | 3 => [[1,2],[3,4]].reverse == [[3,4],[1,2]]
 | 4 => (rank2 [[1,1,0],[0,0,1]]).toOption == some 2
 | 5 =>
   let held : Int := 1*4
   let opposed : Int := 2*3
   held == 4 && opposed == 6 && opposed-held == 2
 | 6 => ((List.range' 1 4).flatMap fun x =>
     (List.range' 1 4).filterMap fun y => if x+y == 3 && x+2*y == 4 then some (x,y) else none) == [(2,1)]
 | _ => false

def relations : List String := ["coordinate-identity-preserving-junction", "junction-scaling-preserving-map-composition", "reversible-row-relation-custody", "image-kernel-distinction-ledger", "held-opposed-volume-orientation", "complete-solution-support-census", "reversible-independent-coordinate-frame", "exact-bilinear-pairing-squared-distance", "invariant-mode-exact-scaling", "nested-rational-mode-enclosure", "universal-multicarrier-coordinate-product", "paired-index-junction-custody", "orientation-and-symmetry-quotient", "exact-invariant-component-decomposition"]
def axes (relation : String) : List (String × String) := [("erased-coordinate-identity","ordered-generated-coordinate-carriers"), ("imported-linear-answer",relation), ("negative-scalar-shortcut","held-opposed-structural-orientation"), ("selected-vectors","complete-declared-coordinate-census"), ("outcome-selected","root-bound-forward-forcing"), ("preopened-result","post-registry-exact-observation"), ("fixed-matrix-only","finite-dimensional-successor-certificate"), ("fit-exception-extra-rule","dated-complete-no-extra-rule")]

def surface (relation : String) : List String × String :=
 let ds := axes relation
 let forms := ds.foldl (fun acc p => acc.flatMap fun xs => [xs ++ [p.1],xs ++ [p.2]]) ([[]] : List (List String))
 (forms.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (ds.map Prod.snd))

-- Python dictionary construction retains the last decision for each key.
def put (ds : List (String × Bool)) (k : String) (b : Bool) :=
 (k,b) :: ds.filter (fun p => p.1 != k)

def reconstruct (cid : String) (sealedDoc : Value) : Except String (Value × Nat) := do
 let some i := SFT.Host.DecimalText.parse (((SFT.Host.Text.chars cid).reverse.takeWhile (· != '-')).reverse) | throw "invalid claim suffix"
 if i > 6 then throw "outside the first six linear entries of this edition"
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
   ("unique_survivor_count",.integer (.ofNat 1)),("complete_linear_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.LinearIndependent
