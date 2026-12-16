import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.AlgorithmObservations
import SFT.MathematicsTranslation.ComplexityWitnesses
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AlgorithmWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations AlgorithmOperations AlgorithmObservations
def edit (xs ys : Word) := Id.run do
  let mut row := List.range (ys.length+1)
  for (a,i) in xs.zipIdx do
    let mut next := [i+1]
    for (b,j) in ys.zipIdx do
      next := next++[min (min ((row.drop (j+1)).head!+1) (next.getLast!+1)) ((row.drop (j)).head!+(if a==b then 0 else 1))]
    row:=next
  return row.getLast!
local instance : BEq Int := ⟨fun a b => decide (a = b)⟩
def component : Nat → Bool
  | 1 => let w:=["a","b","c"]; let t:=(List.range' 1 3).map (fun k => w.take k)
         t.getLast? == some w && t.length==3
  | 2 => let w:=["a","b","c","d"]; (w.zipIdx.find? (·.1=="d")).map Prod.snd==some 3 && w.idxOf "c"==2
  | 3 => let s:=[3,1,2,1]; (FiniteSort.sort s (fun a b => decide (a ≤ b)))==[1,1,2,3] && (FiniteSort.sort s (fun a b => decide (a ≤ b)))==(FiniteSort.sort [1,1,2,3] (fun a b => decide (a ≤ b)))
  | 4 => (["a","b","c"].flatMap fun k => ["c","a","b","a"].filter (·==k))==["a","a","b","c"]
  | 5 => ((List.replicate 2 "u")++["u"]).length==3 && ((List.replicate 2 "u").flatMap fun x => (List.replicate 3 "v").map (x,·)).length==6 && (7/3,7%3)==(2,1)
  | 6 => Nat.gcd 18 12==6 && 2^5%7==4
  | 7 => frac 1 3 + frac 1 6==frac 1 2 && frac 2 3 * frac 3 4==frac 1 2
  | 8 => ((List.range 3).filter (fun k => (["a","b","a","b","a"].drop k).take 3 == ["a","b","a"]))==[0,2]
  | 9 => edit ["a","b","c"] ["a","c"]==1
  | 10 => treeVisit [("r",["a","b"]),("a",["c"])] "r"==["r","a","c","b"]
  | 11 => eqSet (breadth graph "a").2.2 ["a","b","c","d"]
  | 12 => [5,2+1].min? == some 3
  | 13 => [("a","b"),("a","c"),("b","d")].length==3 && eqSet ["a","b","c","d"] ["a","b","c","d"]
  | 14 => some [2,1].sum==[3,4,3].min? && [2,1].sum==3
  | 15 => ((arrangements 2 ["x","y"]).filter fun t => (["a","b"].zip t).all allowed.contains).length==1
  | 16 => ([1,2,3].flatMap fun (x : Nat) => [1,2,3].filterMap fun y => if x+y==2 && x+2*y==3 then some (x,y) else none)==[(1,1)]
  | 17 => eqSet (poly polynomial polynomial) [(2,1),(1,2),(0,1)]
  | 18 => orient (1,1) (2,1) (2,2)=="left" && orient (1,1) (2,2) (3,3)=="aligned"
  | 19 => (hull polygon).length==8
  | 20 => (((List.range' 2 5).foldl (fun (ns : List Nat) _ => ns++[ns.getLast!+ns.dropLast.getLast!]) [1,1]).getLast?)==some 13
  | 21 => greedy intervals==[(1,3),(3,4),(4,6)]
  | 22 => let vs := (List.range 4).flatMap fun w => (combinations w costs).filterMap fun s => if (s.map Prod.fst).sum≤5 then some (s.map Prod.snd).sum else none
          vs.max? == some 7
  | 23 => (products ["left","right"] 3).length==8
  | 24 => ComplexityWitnesses.layers 8==[8,4,2,1]
  | 25 => let rs:=localRounds chain "a"; rs.length==4 && eqSet rs.getLast! ["a","b","c","d"]
  | 26 => frac 6 4==frac 3 2
  | 27 => eqSet ["a","b","a","c"] ["a","b","c"]
  | 28 => (3 : Nat).repeat (fun (v : Rat) => (v+1)/2) 3 == frac 5 4
  | 29 => Expr.atom "a"==Expr.atom "a"
  | 30 => frac 7 8 ≥ frac 3 4
  | _ => false
end SFT.MathematicsTranslation.AlgorithmWitnesses
