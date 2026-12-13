import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex
import SFT.MathematicsTranslation.LinearCommon
import SFT.MathematicsTranslation.LinearBasisDimension

namespace SFT.MathematicsTranslation.Linear

def observation007 := BasisDimension.coordinateImage 1 2 == [3,2]

def inner (v w : List Nat) := (List.zipWith Nat.mul v w).sum
def distanceSquared (v w : List Nat) :=
  (List.zipWith (fun x y => (max x y - min x y)^2) v w).sum
def observation008 := inner [1,2] [3,1] == 5 && distanceSquared [1,2] [3,1] == 5

def observation009 :=
  let m := [[2,1],[1,2]]
  mv m [1,1] == [3,3] &&
    List.zipWith Nat.add (mv m [1,0]) [0,1] == List.zipWith Nat.add (mv m [0,1]) [1,0]

open scoped SFT.Host.RationalArithmetic in
def observation010 :=
  let _ : Pow Rat Nat := ⟨fun x n => Nat.rec (1 : Rat) (fun _ p => p*x) n⟩
  let lo : Rat := 8/5
  let hi : Rat := 13/8
  decide (lo^(2 : Nat) < lo+1 ∧ hi^(2 : Nat) > hi+1)

def outer (v w : List Nat) := v.map fun x => w.map fun y => x*y
def observation011 := outer [1,2] [3,4,5] == [[3,4,5],[6,8,10]]

def tensor3 : List (List (List Nat)) := [[[3,3],[4,4]],[[5,5],[6,6]]]
def observation012 := ((List.range 2).map fun i => (List.range 2).map fun j =>
  ((List.range 2).map fun k => (SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! tensor3 i) j) k)).sum) == [[6,8],[10,12]]

def orderedPairs {α : Type} : List α → List (α × α)
  | [] => []
  | x :: rest => rest.map (fun y => (x,y)) ++ orderedPairs rest
def observation013 := (orderedPairs [1,2]).length == 1 && (orderedPairs [1,2,3]).length == 3

def observation014 :=
  let p := [[1,0],[0,0]]
  let q := [[0,0],[0,1]]
  (sourceProduct p p).toOption == some p && (sourceProduct q q).toOption == some q

end SFT.MathematicsTranslation.Linear
