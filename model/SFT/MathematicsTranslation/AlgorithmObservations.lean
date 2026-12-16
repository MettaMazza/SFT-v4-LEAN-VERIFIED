import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.AlgorithmOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AlgorithmObservations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations AlgorithmOperations
abbrev frac := ComplexityOperations.ratio
def graph : Graph := [("a",["b","c"]),("b",["d"]),("c",["d"])]
def chain : Graph := [("a",["b"]),("b",["c"]),("c",["d"])]
def polygon : List Pt := [(1,1),(3,1),(3,3),(1,3),(2,2)]
def allowed : Edges := [("a","x"),("a","y"),("b","y")]
def polynomial : List (Nat × Int) := [(1,1),(0,1)]
def intervals : List Pt := [(1,3),(2,5),(3,4),(4,6)]
def costs : List Pt := [(2,3),(3,4),(4,5)]
def rationalSolve := ([1,2,3] : List Rat).flatMap fun x => ([1,2,3] : List Rat).filterMap fun y =>
  if x+y==2 && x+2*y==3 then some (x,y) else none
def observation : Nat → Bool
  | 1 => linear ["a","b","c"] "b" == (some 1,[(0,"a"),(1,"b")])
  | 2 => (linear ["a","b","c","d"] "d").1==some 3 && (ordered ["a","b","c","d"] "c").1==some 2
  | 3 => (insertion [3,1,2,1]).1==[1,1,2,3]
  | 4 => bucket ["c","a","b","a"] ["a","b","c"]==["a","a","b","c"]
  | 5 => ((["u","u"]++["u"]).map (fun _ => "u")).length==3 &&
         (["u","u"].flatMap (fun x => ["v","v","v"].map (x,·))).length==6 &&
         wordDivide (List.replicate 7 "u") (List.replicate 3 "v")==some (["part","part"],["u"])
  | 6 => Nat.gcd 18 12==6 && 2^5%7==4
  | 7 => frac 1 3+frac 1 6==frac 1 2 && frac 2 3*frac 3 4==frac 1 2
  | 8 => matchingOffsets ["a","b","a","b","a"] ["a","b","a"]==[0,2]
  | 9 => (edits ["a","b","c"] ["a","c"]).1==1
  | 10 => treeVisit [("r",["a","b"]),("a",["c"])] "r"==["r","a","c","b"]
  | 11 => (breadth graph "a").1==["a","b","c","d"]
  | 12 => ((shortest [("a",[("b",2),("c",5)]),("b",[("c",1)])] "a").1.lookup "c")==some 3
  | 13 => let (_,tree,seen):=breadth [("a",["b","c"]),("b",["c","d"]),("c",["d"])] "a"
          tree==[("a","b"),("a","c"),("b","d")] && eqSet seen ["a","b","c","d"]
  | 14 => [2,1].sum==3 && [3,4,3].min? == some 3
  | 15 => (matchings ["a","b"] ["x","y"] allowed).length==1
  | 16 => rationalSolve==[(1,1)]
  | 17 => eqSet (poly polynomial polynomial) [(2,1),(1,2),(0,1)]
  | 18 => orient (1,1) (2,1) (2,2)=="left" && orient (1,1) (2,2) (3,3)=="aligned"
  | 19 => (hull polygon).length==8
  | 20 => (tiling 6).1==13
  | 21 => greedy intervals==[(1,3),(3,4),(4,6)]
  | 22 => (best costs 5).1.1==7
  | 23 => (products ["left","right"] 3).length==8
  | 24 => ((layers ((List.range 8).map Layer.atom)).map List.length)==[8,4,2,1]
  | 25 => localRounds chain "a"==[["a"],["a","b"],["a","b","c"],["a","b","c","d"]]
  | 26 => frac 6 4==frac 3 2
  | 27 => eqSet (stream ["a","b","a","c"]).1 ["a","b","c"]
  | 28 => (ratIter 3 3).1==frac 5 4
  | 29 => simplify (.node "join" (.atom "a") (.atom "a")) == .atom "a"
  | 30 => frac 7 8 ≥ frac 3 4
  | 31 => true
  | _ => false
end SFT.MathematicsTranslation.AlgorithmObservations
