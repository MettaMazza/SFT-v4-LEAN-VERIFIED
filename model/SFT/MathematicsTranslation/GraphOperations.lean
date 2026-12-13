import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.CombEnumeration
import SFT.Host.Utf8Append

open scoped SFT.Host.IntegerEquality SFT.Host.RationalArithmetic

local instance SFT.MathematicsTranslation.GraphOperations.utf8Append : Append String := ⟨SFT.Host.Utf8Append.append⟩
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Graph
open CombEnumeration
abbrev Edge := Nat × Nat
def vertices := [1,2,3,4]
def c4 : List Edge := [(1,2),(2,3),(3,4),(4,1)]
def relabelled : List Edge := [(1,3),(3,2),(2,4),(4,1)]
def c5 : List Edge := [(1,2),(2,3),(3,4),(4,5),(5,1)]
def dag : List Edge := [(1,2),(1,3),(2,4),(3,4),(4,5)]
def hyper := [[1,2,3],[3,4,5],[1,5,6],[2,4,6]]
def edgesOf (vs : List Nat) : List Edge := (choose 2 vs).filterMap fun
 | [a,b] => some (a,b)
 | _ => none
def canon (es : List Edge) :=
 FiniteSort.sort ((es.map fun (a,b) => (min a b,max a b)).eraseDups) (fun x y => decide (x.1 < y.1 ∨ (x.1 = y.1 ∧ x.2 ≤ y.2)))
-- The source subscripts each assignment at label minus one. Label zero reads its last item.
private def atLabel (xs : List Nat) (label : Nat) : Except String Nat :=
  let item := if label == 0 then xs.getLast? else SFT.Host.CollectionOperations.lookup xs (label-1)
  match item with
  | some x => .ok x
  | none => .error "IndexError"

def imageEdges (p : List Nat) (es : List Edge) : Except String (List Edge) := do
  let image ← es.mapM fun (a,b) => do
    let x ← atLabel p a
    let y ← atLabel p b
    pure (x,y)
  return canon image

def isomorphic (vs : List Nat) (l r : List Edge) : Except String Bool :=
  (permutations vs.length vs).anyM fun p => do
    return (← imageEdges p l) == canon r

def advance (seen : List Nat) (a b : Nat) :=
 if seen.contains a && !seen.contains b then seen ++ [b] else seen
def sweep (both : Bool) (es : List Edge) (seen : List Nat) :=
 es.foldl (fun s (a,b) =>
   let t := advance s a b
   if both then advance t b a else t) seen

def untilStable (step : List Nat → List Nat) (seen : List Nat) : Nat → List Nat
 | 0 => seen
 | n+1 =>
   let next := step seen
   if next == seen then seen else untilStable step next n

-- Each changing sweep adds a previously unseen endpoint. At most two endpoints per edge.
def saturate (both : Bool) (es : List Edge) (start : Nat) :=
 untilStable (sweep both es) [start] (2*es.length+1)
def connected (vs : List Nat) (es : List Edge) :=
 match vs with
 | [] => true
 | a::_ => (saturate true es a).length == vs.length
def reach (start : Nat) (es : List Edge) := saturate false es start

def arcs : List (String × String × Nat) :=
 [("s","a",2),("s","b",1),("a","b",1),("a","t",1),("b","t",2)]
def assignments (caps : List Nat) : List (List Nat) :=
 caps.foldr (fun c rest => (List.range (c+1)).flatMap fun x => rest.map (x :: ·)) [[]]
def cutCapacities : List Nat := (List.range 4).map fun m =>
   let side := "s" :: selected ["a","b"] m
   (arcs.map fun (a,b,c) => if side.contains a && !side.contains b then c else 0).sum
def flowCut : Nat × Nat :=
 let best := (assignments (arcs.map fun e => e.2.2)).foldl (fun best values =>
   let f := (arcs.zip values).map fun ((a,b,_),v) => ((a,b),v)
   let get := fun a b => (f.lookup (a,b)).getD 0
   if get "s" "a" == get "a" "b" + get "a" "t" && get "s" "b" + get "a" "b" == get "b" "t"
   then max best (get "s" "a" + get "s" "b") else best) 0
 let cuts := cutCapacities
 (best,cuts.min?.getD 0)

def colourable (vs : List Nat) (es : List Edge) (k : Nat) : Except String Bool :=
  (words (List.range k) vs.length).anyM fun colours =>
    es.allM fun (a,b) => do
      let x ← atLabel colours a
      let y ← atLabel colours b
      return x != y
def matchingCover : Nat × Nat :=
 let es := [1,2,3].flatMap fun a => [4,5,6].map fun b => (a,b)
 let ms := ((List.range 4).flatMap fun n => choose n es).filter fun s =>
   (s.map Prod.fst).eraseDups.length == s.length && s.length == (s.map Prod.snd).eraseDups.length
 let covers := ((List.range 7).flatMap fun n => choose n (List.range' 1 6)).filter fun s =>
   es.all fun (a,b) => s.contains a || s.contains b
 ((ms.map List.length).max?.getD 0,(covers.map List.length).min?.getD 0)

abbrev Timed := Nat × Nat × Nat
abbrev State := Nat × Nat × List Nat
def timed : List Timed := [(1,2,1),(2,3,2),(3,4,3),(1,4,3),(4,3,2)]
def expand (es : List Timed) (states : List State) :=
 (states ++ states.flatMap (fun (v,time,path) => es.filterMap fun (a,b,t) =>
   if a == v && decide (t ≥ time) then some (b,t,path ++ [b]) else none)).eraseDups

-- Equal-time cycles can generate unbounded paths. Exhausted fuel never returns a partial answer.
def fixed (es : List Timed) (states : List State) : Nat → Option (List State)
 | 0 => none
 | n+1 =>
   let next := expand es states
   if next == states then some states else fixed es next n

def temporalPath (es : List Timed) (start target fuel : Nat) : Option (List (Nat × List Nat)) := do
 let states ← fixed es [(start,0,[start])] fuel
 return FiniteSort.sort ((states.filter fun s => s.1 == target).map Prod.snd) (fun a b => decide (a.1 < b.1 ∨ (a.1 = b.1 ∧ a.2 ≤ b.2)))

def matrix := [[3,2,2,2],[2,3,2,2],[2,2,3,2],[2,2,2,3]]
def mv (m : List (List Nat)) (v : List Nat) := m.map fun row => (List.zipWith Nat.mul row v).sum
def spectralWitness :=
 let u := [1,1,1,1]
 let p := [1,0,0,0]
 let q := [0,1,0,0]
 mv matrix u == u.map (9*·) &&
 List.zipWith Nat.add (mv matrix p) q == List.zipWith Nat.add (mv matrix q) p &&
 ((List.range 4).map fun i => (SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! matrix i) i)).sum == 12

def identityObservation : Except String Bool := do
  unless ← isomorphic vertices c4 relabelled do return false
  let automorphisms ← (permutations 4 vertices).filterM fun p => do
    return (← imageEdges p c4) == canon c4
  return automorphisms.length == 8

def observation001 := identityObservation.toOption == some true
def observation002 := (vertices.all fun v => (reach v (c4 ++ c4.map Prod.swap)).length == 4) && c4.length == 4
def observation003 := flowCut == (3,3)
def observation004 := ((choose 3 (edgesOf vertices)).filter (connected vertices)).length == 16
def observation005 := (4:Int)-6+4 == 2 && decide ((choose 2 (List.range 5)).length > 3*5-6)
def cycleColourObservation : Except String Bool := do
  let vs := List.range' 1 5
  if ← colourable vs c5 2 then return false
  colourable vs c5 3

def observation006 := cycleColourObservation.toOption == some true
def observation007 := matchingCover == (3,3)
def observation008 := ((List.range' 1 5).map fun v => (reach v dag).length-1).sum == 9 &&
 dag.all fun (a,b) => decide (a < b)
def observation009 := (1:Rat)/2+2/3 == 7/6 && decide ((7:Rat)/6 < 1/1+1/3)
def observation010 := hyper.length == 4 && (List.range' 1 6).all fun v => (hyper.filter fun e => e.contains v).length == 2
def observation011 := ((List.range 3).map fun n => (choose n (List.range 4)).length).sum == 11 &&
 (choose 2 (List.range 4)).length == 6
def observation012 := ((List.range 8).filter fun m => connected [1,2,3] (selected [(1,2),(2,3),(1,3)] m)).length == 4
def observation013 := spectralWitness
def observation014 := temporalPath timed 1 4 6 == some [(3,[1,2,3,4]),(3,[1,4])]

def ordered (p : List Nat) := dag.all fun (a,b) => decide (p.idxOf a < p.idxOf b)
theorem allOrders : ((permutations 5 (List.range' 1 5)).filter ordered) =
 [[1,2,3,4,5],[1,3,2,4,5]] := by decide +kernel
theorem predecessorMissingEdge : (timed.any fun (a,b,_) => a == 1 && b == 3) = false := by decide +kernel
theorem correctedTimes : (timed.contains (1,4,3) && timed.contains (4,3,2)) = true := by decide +kernel
end SFT.MathematicsTranslation.Graph
