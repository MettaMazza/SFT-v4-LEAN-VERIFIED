import SFT.MathematicsTranslation.CombEnumeration
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

-- A positive next part consumes at least one unit of the remainder.
private def partitions : Nat → Nat → Nat → List (List Nat)
 | 0,n,_ => if n = 0 then [[]] else []
 | fuel+1,n,least =>
  if n = 0 then [[]] else
  (List.range' least (n+1-least)).flatMap fun k =>
   if 0 < k then (partitions fuel (n-k) k).map (k :: ·) else []
def integerPartitions (n least : Nat) := partitions n n least

def antichainMax (n : Nat) : Nat :=
 let subsets := (List.range (n+1)).flatMap fun k => choose k (List.range n)
 (List.range (2^subsets.length)).foldl (fun best mask =>
   let chosen := selected subsets mask
   if chosen.length ≤ best then best
   else if pairwise incomparable chosen then chosen.length else best) 0

def maxCode (ws : List (List Nat)) (d : Nat) : Nat :=
 (List.range (2^ws.length)).foldl (fun best mask =>
   if population mask ws.length ≤ best then best
   else
    let chosen := selected ws mask
    if pairwise (fun a b => decide (hamming a b ≥ d)) chosen then chosen.length else best) 0

def ramseyK6 : Bool :=
 let vertices := List.range 6
 let edges := choose 2 vertices
 let triangles := choose 3 vertices
 (List.range (2^edges.length)).all fun mask =>
   let colors := colorEdges edges mask
   triangles.any (monochrome colors)

def setPartitions : List Nat → List (List (List Nat))
 | [] => [[]]
 | a::xs =>
   let out := (setPartitions xs).flatMap fun rest =>
     ([a] :: rest) :: (rest.zipIdx.map fun (b,i) =>
       rest.take i ++ [sortedBlock (a::b)] ++ rest.drop (i+1))
   (out.map fun p => sortedPartition (p.map sortedBlock)).eraseDups

def observation001 := 3+4 == 7 && ((List.range 3).flatMap fun a => (List.range 4).map fun b => (a,b)).length == 12
def observation002 := (permutations 5 (List.range 5)).length == 120 && (choose 2 (List.range 5)).length == 10
def observation003 := (List.range' 2 6 2 ++ List.range' 3 4 3).eraseDups.length == 6+4-2 && 6+4-2 == 8
def observation004 := (words (List.range 3) 7).all fun w =>
 decide (((List.range 3).map fun b => w.count b).foldl Nat.max 0 ≥ 3)
def observation005 := (List.range' 1 8).all fun n => (words [1,2] n).length == 2^n
def observation006 := (integerPartitions 5 1).length == 7 && (integerPartitions 5 1).all fun p => p.sum == 5
def observation007 := antichainMax 4 == 6
def observation008 :=
 let ws := words [0,1] 3
 ((ws.map List.sum).sum : Rat)/8 == (3:Rat)/2 && ws.any fun w => decide (w.sum ≥ 2)
def observation009 :=
 ((List.range' 1 7).all fun p => (fano.filter fun b => b.contains p).length == 3) &&
 (choose 2 (List.range' 1 7)).all fun q => (fano.filter (subset q)).length == 1
def observation010 := maxCode (words [0,1] 3) 3 == 2
def observation011 := ramseyK6
def preliminary012 := (fun (_ : Unit) => true) ()
def observation012 := (setPartitions [1,2,3,4]).length == 15
end SFT.MathematicsTranslation.Comb
