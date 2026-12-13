import Init.Data.Rat.Basic
import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.IntegerEquality
open scoped SFT.Host.IntegerEquality

namespace SFT.MathematicsTranslation.ReconstructionChecks

def fieldCoverage {α : Type} [BEq α] [ToString α] (expected actual : List α) :=
  expected == actual && expected.length == (expected.map toString).eraseDups.length
private def reducedFraction (num : Int) (den : Nat) : Option Rat :=
  let divisor := num.natAbs.gcd den
  let n := num / (divisor : Int)
  let d := den / divisor
  if nz : d = 0 then none
  else if coprime : n.natAbs.gcd d = 1 then some ⟨n, d, nz, coprime⟩
  else none

def rational (p : Int × Int) : Option Rat :=
  match p.2 with
  | .ofNat 0 => none
  | .ofNat (d+1) => reducedFraction p.1 (d+1)
  | .negSucc d => reducedFraction (-p.1) (d+1)
def rationalTest (l r : Int × Int) (test : Rat → Rat → Bool) :=
  (rational l).any fun x => (rational r).any fun y => test x y
def strictChain (values : List Int) := values.length ≥ 2 &&
  (values.zip values.tail).all (fun (l,r) => decide (l < r))
def uniqueValues {α : Type} [ToString α] (values : List α) :=
  !values.isEmpty && values.length == (values.map toString).eraseDups.length
def atLeast (values : List Int) (bound : Int) :=
  !values.isEmpty && values.all (fun x => decide (x ≥ bound))
def successorTrace (values : List Int) :=
  !values.isEmpty && (values.zip values.tail).all (fun (l,r) => r == l+1)
def productCount (axes : List Int) (expected : Int) :=
  axes.all (fun a => decide (a > 0)) && axes.foldl (·*·) 1 == expected
def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n
def factorialTable (values : List Nat) :=
  !values.isEmpty && values.all (fun n => n > 0 && factorial n == n*factorial (n-1))

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => [false,true].flatMap fun b => (words n).map (b :: ·)
private def bitAt (value position : Nat) : Bool :=
  decide (value / 2^position % 2 = 1)

def wordRoundtrip (maximum : Int) : Bool :=
  maximum ≥ 0 && (List.range (maximum.toNat+1)).all fun length =>
    (words length).all fun word =>
      let payload := (length,word.zipIdx.foldl (fun n (bit,i) => if bit then n+2^i else n) (0 : Nat))
      (List.range payload.1).map (fun i => bitAt payload.2 i) == word

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => ((choose k xs).map (x :: ·)) ++ choose (k+1) xs

def ramseySix :=
  let vertices := List.range 6
  let edges := choose 2 vertices
  let triangles := choose 3 vertices
  let index := edges.zipIdx
  (List.range (2^edges.length)).all fun mask =>
    triangles.any fun triangle =>
      let colors := (choose 2 triangle).mapM fun edge =>
        (index.lookup (FiniteSort.sort edge (· ≤ ·))).map (bitAt mask)
      colors.any fun cs => cs.eraseDups.length == 1

def implication :=
  [false,true].all fun p => [false,true].all fun q =>
    let imp := !p || q
    !(p && imp) || q
def contradiction := [false,true].all fun p => !(p && !p)

end SFT.MathematicsTranslation.ReconstructionChecks
