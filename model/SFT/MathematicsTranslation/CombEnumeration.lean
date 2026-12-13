import SFT.MathematicsTranslation.FiniteSort
import Std
namespace SFT.MathematicsTranslation.CombEnumeration

def choose {α : Type} : Nat → List α → List (List α)
 | 0,_ => [[]]
 | _+1,[] => []
 | k+1,x::xs => ((choose k xs).map (x :: ·)) ++ choose (k+1) xs

def words (alphabet : List Nat) : Nat → List (List Nat)
 | 0 => [[]]
 | n+1 => alphabet.flatMap fun x => (words alphabet n).map (x :: ·)

def permutations : Nat → List Nat → List (List Nat)
 | 0,_ => [[]]
 | n+1,xs => xs.zipIdx.flatMap fun (a,i) =>
   (permutations n (xs.eraseIdx i)).map (a :: ·)

def maskBit (mask i : Nat) := decide ((mask >>> i) % 2 = 1)

def selected {α : Type} (xs : List α) (mask : Nat) : List α :=
 (xs.zipIdx.filter fun p => (maskBit mask) p.2).map Prod.fst

def population (mask width : Nat) := ((List.range width).filter (maskBit mask)).length

def pairwise {α : Type} (ok : α → α → Bool) : List α → Bool
 | [] => true
 | a::rest => rest.all (ok a) && pairwise ok rest

def subset (a b : List Nat) := a.all b.contains
def proper (a b : List Nat) := subset a b && !(subset b a)
def incomparable (a b : List Nat) := !(proper a b || proper b a)
def hamming (a b : List Nat) := ((a.zip b).filter fun p => p.1 != p.2).length

def monochrome (colors : List (List Nat × Bool)) (t : List Nat) : Bool :=
 let values := (choose 2 t).map fun edge =>
   colors.lookup (FiniteSort.sort edge (· ≤ ·))
 values.all Option.isSome && values.eraseDups.length == 1

def colorEdges (edges : List (List Nat)) (mask : Nat) :=
 edges.zipIdx.map fun (e,i) => (e,(maskBit mask) i)

def sortedBlock (xs : List Nat) := FiniteSort.sort xs (· ≤ ·)
def sortedPartition (xs : List (List Nat)) := FiniteSort.sort xs (fun a b => decide (a ≤ b))
def fano : List (List Nat) := [[1,2,3],[1,4,5],[1,6,7],[2,4,6],[2,5,7],[3,4,7],[3,5,6]]
end SFT.MathematicsTranslation.CombEnumeration
