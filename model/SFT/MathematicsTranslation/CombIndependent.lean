import SFT.Host.RationalArithmetic
import SFT.Host.DecimalText
import SFT.MathematicsTranslation.FiniteSort
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.CombIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

-- This implementation builds selections by index and words by extending prefixes.
def choose {α : Type} : Nat → List α → List (List α)
 | 0,_ => [[]]
 | k+1,xs => xs.zipIdx.flatMap fun (x,i) =>
   (choose k (xs.drop (i+1))).map (x :: ·)

def words (alphabet : List Nat) (n : Nat) : List (List Nat) :=
 (List.range n).foldl (fun acc _ => acc.flatMap fun xs => alphabet.map fun a => xs ++ [a]) [[]]

def permutations : Nat → List Nat → List (List Nat)
 | 0,_ => [[]]
 | k+1,xs => xs.zipIdx.flatMap fun (x,i) =>
   (permutations k (xs.take i ++ xs.drop (i+1))).map (x :: ·)

def selected {α : Type} (xs : List α) (mask : Nat) :=
 xs.zipIdx.filterMap fun (x,i) => if (mask / 2^i)%2 == 1 then some x else none

def population (mask width : Nat) := (selected (List.range width) mask).length

def pairwise {α : Type} (ok : α → α → Bool) (xs : List α) :=
 xs.zipIdx.all fun (a,i) => (xs.drop (i+1)).all (ok a)

def subset (a b : List Nat) := a.all fun x => b.contains x
def incomparable (a b : List Nat) :=
 !((subset a b && !(subset b a)) || (subset b a && !(subset a b)))
def hamming (a b : List Nat) :=
 (a.zip b).foldl (fun n p => if p.1 == p.2 then n else n+1) 0

def colorEdges (edges : List (List Nat)) (mask : Nat) :=
 edges.zipIdx.map fun (e,i) => (e,(mask / 2^i)%2)

def monochrome (colors : List (List Nat × Nat)) (t : List Nat) :=
 let values := (choose 2 t).map fun edge =>
   (colors.find? fun p => p.1 == FiniteSort.sort edge (· ≤ ·)).map Prod.snd
 values.all Option.isSome && values.eraseDups.length == 1

def sortedBlock (xs : List Nat) := FiniteSort.sort xs (· ≤ ·)
def sortedPartition (xs : List (List Nat)) := FiniteSort.sort xs (fun a b => decide (a ≤ b))

private def partitionCount : Nat → Nat → Nat → Nat
 | 0, n, _ => if n = 0 then 1 else 0
 | fuel+1, n, m =>
   if n = 0 then 1
   else ((List.range' m (n+1-m)).map fun k =>
     if 0 < k then partitionCount fuel (n-k) k else 0).sum
def partitions (n m : Nat) : Nat := partitionCount n n m

def antichain : Nat :=
 let s := (List.range 5).flatMap fun k => choose k (List.range 4)
 (List.range (2^16)).foldl (fun best mask =>
   if population mask 16 ≤ best then best
   else
    let q := selected s mask
    if pairwise incomparable q then q.length else best) 0

def codeMax : Nat :=
 let w := words [0,1] 3
 (List.range (2^8)).foldl (fun best mask =>
   let q := selected w mask
   if decide (q.length > best) && pairwise (fun a b => decide (hamming a b ≥ 3)) q
   then q.length else best) 0

def ramsey : Bool :=
 let e := choose 2 (List.range 6)
 (List.range (2^15)).all fun mask =>
   let c := colorEdges e mask
   (choose 3 (List.range 6)).any (monochrome c)

def setparts : List Nat → List (List (List Nat))
 | [] => [[]]
 | a::xs =>
   ((setparts xs).flatMap fun p =>
     sortedPartition ([a]::p) :: (p.zipIdx.map fun (b,i) =>
       sortedPartition (p.set i (sortedBlock (a::b))))).eraseDups

def witness : Nat → Bool
 | 1 => 3+4 == 7 && ((List.range 3).flatMap fun a => (List.range 4).map fun b => (a,b)).length == 12
 | 2 => (permutations 5 (List.range 5)).length == 120 && (choose 2 (List.range 5)).length == 10
 | 3 => (List.range' 2 6 2 ++ List.range' 3 4 3).eraseDups.length == 8
 | 4 => (words (List.range 3) 7).all fun w => decide (((List.range 3).map fun b => w.count b).foldl Nat.max 0 ≥ 3)
 | 5 => (List.range' 1 8).all fun n => (words [1,2] n).length == 2^n
 | 6 => partitions 5 1 == 7
 | 7 => antichain == 6
 | 8 => (((words [0,1] 3).map List.sum).sum : Rat)/8 == (3:Rat)/2
 | 9 =>
   let blocks : List (List Nat) := [[1,2,3],[1,4,5],[1,6,7],[2,4,6],[2,5,7],[3,4,7],[3,5,6]]
   ((List.range' 1 7).all fun p => (blocks.filter fun b => b.contains p).length == 3) &&
   (choose 2 (List.range' 1 7)).all fun q => (blocks.filter (subset q)).length == 1
 | 10 => codeMax == 2
 | 11 => ramsey
 | 12 => (setparts [1,2,3,4]).length == 15
 | _ => false

def relations : List String := ["disjoint-sum-product-bijection-count", "ordered-and-unordered-selection-census", "overlap-corrected-support-ledger", "complete-occupancy-lower-bound", "compositional-count-recurrence", "unordered-positive-part-incidence", "complete-feasible-family-extremum", "complete-support-average-existence", "balanced-complete-incidence-design", "complete-distance-packing-census", "complete-colouring-forced-substructure", "structure-species-composition-census"]
def axes (relation : String) : List (String × String) := [("untracked-objects","complete-generated-carriers"), ("imported-count-formula",relation), ("uncontrolled-identification","declared-order-or-symmetry"), ("selected-samples","complete-declared-census"), ("outcome-selected","root-bound-forward-forcing"), ("preopened-result","post-registry-exact-observation"), ("fixed-table-only","finite-successor-certificate"), ("fit-exception-extra-rule","dated-complete-no-extra-rule")]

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
   ("unique_survivor_count",.integer (.ofNat 1)),("complete_combinatorial_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.CombIndependent
