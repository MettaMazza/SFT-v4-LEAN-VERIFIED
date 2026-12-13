import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.ListIndex
import SFT.MathematicsTranslation.GeneratedLaw
namespace SFT.MathematicsTranslation.Algebra

def carrier := [1,2,3]
def cyclicTable := [[1,2,3],[2,3,1],[3,1,2]]
def op (a b : Nat) := SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! cyclicTable (a-1)) (b-1)
def triples {α} (xs : List α) (p : α → α → α → Bool) :=
  xs.all fun a => xs.all fun b => xs.all fun c => p a b c
def pairs (xs : List Nat) := xs.flatMap fun x => xs.map fun y => [x,y]
def cosets (n h : Nat) :=
  ((List.range n).map fun x => (FiniteSort.sort ([0,h].map fun y => (x+y)%n) (fun a b => decide (a ≤ b)))).eraseDups
def leftDist (n a b c : Nat) := a*(b+c)%n == (a*b%n+a*c%n)%n
def add (x y : List Nat) := List.zipWith (· + ·) x y
def permutations {α} : List α → List (List α)
  | [] => [[]]
  | h :: t => (permutations t).flatMap fun p =>
    (List.range (p.length+1)).map fun i => p.take i ++ [h] ++ p.drop i

def observation : Nat → Bool
  | 1 => ([1,2] : List Nat).all fun a => [1,2].all fun (_ : Nat) => [1,2].contains a
  | 2 => triples carrier fun a b c => op (op a b) c == op a (op b c)
  | 3 => carrier.all fun a => op 1 a == a && a == op a 1
  | 4 => carrier.all fun a => (carrier.filter fun b => op a b == 1).length == 1
  | 5 => (permutations carrier).length == 6
  | 6 => (cosets 4 2).length == 2
  | 7 => triples (List.range 3) fun a b c =>
    leftDist 3 a b c && (a+b)*c%3 == (a*c%3+b*c%3)%3
  | 8 => [1,2,3,4].all fun a => [1,2,3,4].all fun b => a*b%5 != 0
  | 9 => [1,2,3,4].all fun a => ([1,2,3,4].filter fun b => a*b%5 == 1).length == 1
  | 10 => [0,1].all fun s => (pairs [0,1]).all fun x => (pairs [0,1]).all fun y =>
    x.zipWith (fun a b => s*((a+b)%2)%2) y ==
    x.zipWith (fun a b => (s*a%2+s*b%2)%2) y
  | 11 => triples (pairs [1,2]) fun x y z =>
    x.zipWith (· * ·) (add y z) == add (x.zipWith (· * ·) y) (x.zipWith (· * ·) z)
  | 12 => (cosets 6 3).length == 3
  | 13 => ([2,2] : List Nat) == [2,2].reverse &&
    add [1,0].reverse [1,0] == add [1,0] [1,0].reverse
  | 14 => (([0,1] : List Nat).map fun x => [x,0]) ==
    ((pairs [0,1]).filter fun v => (SFT.Host.ListIndex.get! v 1) == 0)
  | 15 => triples carrier fun a b c =>
    max (max a b) c == max a (max b c) && max a b == max b a && max a a == a
  | 16 => (((1,2),(3,4)) : (Nat × Nat) × (Nat × Nat)) == ((1,2),(3,4))
  | _ => false
end SFT.MathematicsTranslation.Algebra
