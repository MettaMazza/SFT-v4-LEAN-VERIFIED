import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.OrderObservations
namespace SFT.MathematicsTranslation.Topology
open Order (subsets)
abbrev Edge := Nat × Nat
def opens := [[],[1],[1,2]]
def faces := [[1],[2],[3],[1,2],[2,3],[1,3],[1,2,3]]
def union (a b : List Nat) := (SFT.MathematicsTranslation.FiniteSort.sort (a++b).eraseDups (fun a b : Nat => decide (a ≤ b)))
def inter (a b : List Nat) := a.filter b.contains
def scan (edges : List Edge) (vs : List Nat) :=
 edges.foldl (fun s (a,b) =>
   let s := if s.contains a && !s.contains b then b::s else s
   if s.contains b && !s.contains a then a::s else s) vs
def component (edges : List Edge) : Nat → List Nat → List Nat
 | 0,s => s
 | n+1,s =>
   let t := scan edges s
   if t.length == s.length then t else component edges n t
def components (edges : List Edge) : Nat → List Nat → List (List Nat)
 | 0,_ => []
 | _+1,[] => []
 | n+1,h::t =>
   let c := component edges (edges.length*2+1) [h]
   c :: components edges n (t.filter fun v => !c.contains v)
def count (vs : List Nat) (edges : List Edge) := (components edges vs.length vs).length
def edges : List Edge := [(1,2),(2,3),(1,3)]
def parity (xs : List (List Nat)) :=
 xs.foldl (fun s t => (s.filter fun v => !t.contains v) ++ (t.filter fun v => !s.contains v)) []
def squarePaths (xs : List Nat) := xs.zipIdx.filterMap fun (x,i) => if i%2 == 0 then some x else none
def disjointSingletons (both : Bool) := [1,2,3].all fun a => [1,2,3].all fun b =>
 a == b || ((!both || [a] != [b]) && ![a].contains b)
def cartesian := [1,2].flatMap fun x => [3,4,5].map fun y => (x,y)
def downward (ts : List (List Nat)) := ts.length == 7 && ts.all fun f =>
 ((subsets f).filter fun s => !s.isEmpty).all ts.contains

def observation : Nat → Bool
 | 1 => (subsets opens).all fun f => opens.contains (f.foldl union []) &&
   opens.contains (f.foldl inter [1,2])
 | 2 => opens.all opens.contains
 | 3 => union [1,2] [2,3] == [1,2,3]
 | 4 => count [1,2,3,4,5] [(1,2),(2,3),(4,5)] == 2
 | 5 => disjointSingletons true
 | 6 => cartesian.length == 6 && [[1,2],[3]].eraseDups.length == 2
 | 7 => downward faces
 | 8 => squarePaths [1,2,4] == squarePaths [1,3,4]
 | 9 => 3+1 == 3+1
 | 10 => parity [[1,2],[2,3],[1,3]] == []
 | 11 => (edges.map fun _ => 1).sum == 3
 | 12 => (List.range' 1 4).all fun v => [v,1+(v%4),if v==1 then 4 else v-1].eraseDups.length == 3
 | 13 => (SFT.MathematicsTranslation.FiniteSort.sort [1,2,3,1,2,3] (fun a b : Nat => decide (a ≤ b))) == (SFT.MathematicsTranslation.FiniteSort.sort [2,3,1,2,3,1] (fun a b : Nat => decide (a ≤ b)))
 | 14 => ([[],[(1,2),(3,4)],[(1,2),(2,3),(3,4)]].map (count [1,2,3,4])) == [4,2,1]
 | _ => false
def independentWitness : Nat → Bool
 | 5 => disjointSingletons false
 | 6 => cartesian.length == 6
 | 7 => downward ((subsets [1,2,3]).filter fun s => !s.isEmpty)
 | i => observation i
end SFT.MathematicsTranslation.Topology
