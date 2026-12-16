import SFT.Host.RationalArithmetic
import SFT.Host.DecimalText
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.CombIndependent
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.GraphIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

open SFT.MathematicsTranslation.CombIndependent (choose permutations words selected)
abbrev Edge := Nat × Nat
def undirected (es : List Edge) :=
 (es.map fun (a,b) => if a ≤ b then (a,b) else (b,a)).eraseDups
def sameEdges (a b : List Edge) :=
 let l := undirected a
 let r := undirected b
 l.length == r.length && l.all r.contains

def visit (es : List Edge) (seen front : List Nat) : Nat → List Nat
 | 0 => seen
 | n+1 => match front with
   | [] => seen
   | a::rest =>
     let next := (es.filterMap fun (x,y) =>
       if a == y then some x else if a == x then some y else none).eraseDups.filter fun b => !seen.contains b
     visit es (seen ++ next) (next.reverse ++ rest) n

def conn (vs : List Nat) (es : List Edge) : Except String Bool :=
 match vs with
 | [] => .error "IndexError"
 | start :: _ => .ok ((visit (undirected es) [start] [start] (2*es.length+1)).length == vs.length)
def reachable (a : Nat) (es : List Edge) :=
 (List.range (es.length+1)).foldl (fun seen _ =>
   (seen ++ ((es.filter fun e => seen.contains e.1).map Prod.snd)).eraseDups) [a]

def maxflowcut :=
 let arcs : List (Nat × Nat × Nat) := [(0,1,2),(0,2,1),(1,2,1),(1,3,1),(2,3,2)]
 let fs := arcs.foldl (fun acc e => acc.flatMap fun f => (List.range (e.2.2+1)).map fun x => f ++ [x]) ([[]] : List (List Nat))
 let flows := fs.filterMap fun f =>
   if (f.drop (0)).head! == (f.drop (2)).head!+(f.drop (3)).head! && (f.drop (1)).head!+(f.drop (2)).head! == (f.drop (4)).head! then some ((f.drop (0)).head!+(f.drop (1)).head!) else none
 let cuts := (words [0,1] 2).map fun bits =>
   let side := [0] ++ (if (bits.drop (0)).head! == 1 then [1] else []) ++ (if (bits.drop (1)).head! == 1 then [2] else [])
   ((arcs.filter fun (x,y,_) => side.contains x && !side.contains y).map fun e => e.2.2).sum
 flows.max? == cuts.min? && cuts.min? == some 3

def colour (k : Nat) :=
 let es : List Edge := [(0,1),(1,2),(2,3),(3,4),(4,0)]
 (words (List.range k) 5).any fun c => es.all fun (a,b) => (c.drop (a)).head! != (c.drop (b)).head!

def spectral :=
 let m := [[3,2,2,2],[2,3,2,2],[2,2,3,2],[2,2,2,3]]
 let mul := fun (v : List Nat) => m.map fun r => ((r.zip v).map fun (a,b) => a*b).sum
 let p := [1,0,0,0]
 let q := [0,1,0,0]
 mul [1,1,1,1] == [9,9,9,9] && List.zipWith Nat.add (mul p) q == List.zipWith Nat.add (mul q) p &&
 ((List.range 4).map fun i => (((m.drop (i)).head!).drop (i)).head!).sum == 12

def witness : Nat → Bool
 | 1 =>
   let c : List Edge := [(1,2),(2,3),(3,4),(4,1)]
   let r : List Edge := [(1,3),(3,2),(2,4),(4,1)]
   let ps := permutations 4 [1,2,3,4]
   let image := fun (p : List Nat) => c.map fun (a,b) => ((p.drop (a-1)).head!,(p.drop (b-1)).head!)
   (ps.any fun p => sameEdges (image p) r) && (ps.filter fun p => sameEdges (image p) c).length == 8
 | 2 =>
   let c : List Edge := [(1,2),(2,3),(3,4),(4,1)]
   (List.range' 1 4).all fun v => (reachable v (c ++ c.map Prod.swap)).length == 4
 | 3 => maxflowcut
 | 4 =>
   let vs := [1,2,3,4]
   let es := (choose 2 vs).map fun p => ((p.drop (0)).head!,(p.drop (1)).head!)
   ((choose 3 es).filterM (conn vs)).toOption.map List.length == some 16
 | 5 => (4:Int)-6+4 == 2 && decide (10 > 9)
 | 6 => !(colour 2) && colour 3
 | 7 =>
   let e := [1,2,3].flatMap fun a => [4,5,6].map fun b => (a,b)
   let ms := ((List.range 4).flatMap fun n => choose n e).filter fun s =>
     (s.map Prod.fst).eraseDups.length == s.length && s.length == (s.map Prod.snd).eraseDups.length
   let cs := ((List.range 7).flatMap fun n => choose n (List.range' 1 6)).filter fun s =>
     e.all fun (a,b) => s.contains a || s.contains b
   (ms.map List.length).max? == (cs.map List.length).min? && (cs.map List.length).min? == some 3
 | 8 =>
   let es : List Edge := [(1,2),(1,3),(2,4),(3,4),(4,5)]
   ((List.range' 1 5).map fun v => (reachable v es).length-1).sum == 9
 | 9 => (1:Rat)/2+2/3 == 7/6 && decide ((7:Rat)/6 < 4/3)
 | 10 =>
   let h := [[1,2,3],[3,4,5],[1,5,6],[2,4,6]]
   (List.range' 1 6).all fun v => (h.filter fun e => e.contains v).length == 2
 | 11 =>
   let sets := (List.range 3).flatMap fun n => choose n (List.range 4)
   let hereditary := sets.all fun s => (List.range (s.length+1)).all fun n => (choose n s).all sets.contains
   let exchange := sets.all fun a => sets.all fun b =>
     decide (a.length ≥ b.length) || b.any fun x => !a.contains x && sets.contains (FiniteSort.sort (x::a) (· ≤ ·))
   sets.length == 11 && hereditary && exchange
 | 12 => ((List.range 8).filterM fun m => conn [1,2,3] (selected [(1,2),(2,3),(1,3)] m)).toOption.map List.length == some 4
 | 13 => spectral
 | 14 =>
   let es : List (Nat × Nat × Nat) := [(1,2,1),(2,3,2),(3,4,3),(1,4,3),(4,3,2)]
   let init : List (Nat × Nat × List Nat) := [(1,0,[1])]
   let paths := (List.range 5).foldl (fun ps _ =>
     ps ++ (ps.flatMap fun (a,time,p) => es.filterMap fun (x,b,t) =>
       if x == a && decide (t ≥ time) && !p.contains b then some (b,t,p ++ [b]) else none).eraseDups) init
   (paths.any fun (v,_,p) => v == 4 && p == [1,2,3,4]) &&
   !(paths.any fun (v,_,p) => v == 3 && p == [1,4,3])
 | _ => false

def relations : List String := ["exact-adjacency-bijection-isomorphism", "generated-incidence-path-closure", "cut-flow-dual-custody", "acyclic-connected-spanning-incidence", "face-edge-vertex-embedding-custody", "least-lawful-distinction-partition", "disjoint-incidence-packing-cover-duality", "orientation-retained-causal-closure", "exact-part-path-accumulation", "multi-carrier-incidence-custody", "hereditary-exchange-independence", "complete-failure-mask-support", "even-walk-mode-correspondence", "time-ordered-incidence-composition"]
def axes (relation : String) : List (String × String) := [("anonymous-or-lost-vertices","complete-generated-vertices"), ("imported-edge-answer",relation), ("erased-direction","declared-directed-or-undirected-boundary"), ("selected-subgraphs","complete-declared-graph-census"), ("outcome-selected","root-bound-forward-forcing"), ("preopened-result","post-registry-exact-observation"), ("fixed-example-only","finite-successor-certificate"), ("fit-exception-extra-rule","dated-complete-no-extra-rule")]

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
   ("unique_survivor_count",.integer (.ofNat 1)),("complete_graph_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.GraphIndependent
