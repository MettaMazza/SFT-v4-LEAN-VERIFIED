import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic

namespace SFT.MathematicsTranslation.Order

def groundSet := [1,2,3]
def combinations {α} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | n+1, h::t => ((combinations n t).map (h :: ·)) ++ combinations (n+1) t
def subsets {α} (s : List α) := (List.range (s.length+1)).flatMap (combinations · s)
def support := subsets groundSet
def subset (a b : List Nat) := a.all b.contains
def meet (a b : List Nat) := a.filter b.contains
def join (a b : List Nat) := groundSet.filter fun x => a.contains x || b.contains x
def close (a : List Nat) := join a (if a.contains 1 then [2] else [])
def image (a : List Nat) := (a.map fun x => if [1,2].contains x then 1 else 2).eraseDups
def inverse (b : List Nat) := groundSet.filter fun x => b.contains (if [1,2].contains x then 1 else 2)
def everyPair {α} (xs : List α) (p : α → α → Bool) := xs.all fun a => xs.all (p a)
def everyTriple {α} (xs : List α) (p : α → α → α → Bool) := xs.all fun a => everyPair xs (p a)
def antisymmetric := everyPair support fun a b => !(subset a b && subset b a) || a == b
def observation : Nat → Bool
  | 1 =>
    let words : List (List Nat) := [[1],[1,2],[2,1,2]]
    let rel := fun (a b : List Nat) => decide (a.length ≤ b.length)
    words.all (fun a => rel a a) && everyTriple words fun a b c => !(rel a b && rel b c) || rel a c
  | 2 => support.all (fun a => subset a a) && antisymmetric &&
    everyTriple support fun a b c => !(subset a b && subset b c) || subset a c
  | 3 => everyPair ([1/3,1/2,2/3,1] : List Rat) fun a b => decide (a ≤ b ∨ b ≤ a)
  | 4 => everyPair support fun a b => subset (meet a b) a && subset (meet a b) b &&
    subset a (join a b) && subset b (join a b)
  | 5 => everyTriple support fun a b c => meet a (join b c) == join (meet a b) (meet a c) &&
    join a (meet b c) == meet (join a b) (join a c)
  | 6 => support.all fun a => (support.filter fun b => meet a b == [] && join a b == groundSet).length == 1
  | 7 => support.all (fun a => subset a (close a) && close (close a) == close a) &&
    everyPair support fun a b => !(subset a b) || subset (close a) (close b)
  | 8 => support.all fun a => (subsets [1,2]).all fun b => subset (image a) b == subset a (inverse b)
  | 9 => (List.range' 1 4).all fun x => (List.range' 1 x).max? == some x
  | 10 => everyPair (List.range' 1 4) fun a b => decide (a ≤ b → min (a+1) 4 ≤ min (b+1) 4)
  | 11 => join [] [1] == [1] && join [1] [1] == [1]
  | 12 => (subsets support).all fun family =>
    support.contains (family.foldl join []) && support.contains (family.foldl meet groundSet)
  | _ => false
def independentWitness (i : Nat) := if i == 2 then antisymmetric else observation i

end SFT.MathematicsTranslation.Order
