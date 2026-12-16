import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.Chemistry.HandoffSource
import Init.Data.Rat.Basic

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ObligationIndependentChecks
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def signed : Value → Option Int
  | .integer n => some n
  | _ => none
def numeric : Value → Option Int
  | .boolean b => some (if b then 1 else 0)
  | v => signed v
def pair (v : Value) : Except String Rat := do
  let .array [l,r] := v | throw "bad rational pair"
  let some a := numeric l | throw "bad rational numerator"
  let some b := numeric r | throw "bad rational denominator"
  if b == 0 then throw "zero denominator"
  return (a : Rat) / (b : Rat)

def digits : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => [0,1].flatMap fun d => (digits n).map (d :: ·)
def roundtrip (limit : Nat) :=
  (List.range (limit+1)).all fun width => (digits width).all fun word =>
    let combined := word.zipIdx.foldl (fun sum (digit,i) => sum+digit*2^i) 0
    (List.range width).map (fun i => (combined / 2^i) % 2) == word

def choose {α : Type} : Nat → List α → List (List α)
  | 0,_ => [[]]
  | _+1,[] => []
  | k+1,x::xs => ((choose k xs).map (x :: ·)) ++ choose (k+1) xs
def ramsey :=
  let vertices := List.range 6
  let edges := choose 2 vertices
  let triples := choose 3 vertices
  let position := edges.zipIdx
  (digits edges.length).all fun colouring =>
    triples.any fun t =>
      let indices := (choose 2 t).mapM (fun e => position.lookup (FiniteSort.sort e (· ≤ ·)))
      indices.any fun ix => ix.head?.any fun i => ix.tail.all fun j => (colouring.drop j).head? == (colouring.drop i).head?

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n
def factorialTable (xs : List Nat) :=
  let maximum := xs.foldl max 0
  let table := (List.range maximum).foldl (fun (t : List Nat) n => t ++ [t.getLast! * (n+1)]) [1]
  !xs.isEmpty && xs.all fun n => n > 0 && (table.drop n).head? == some (factorial n)

def check (row : Value) : Except String Bool := do
  let k ← str row "kind"
  let vals := get row "values"
  let l := get row "left"
  let r := get row "right"
  match k with
  | "field_coverage" =>
    let .array xs := get row "expected" | return false
    return sameValue (.array xs) (get row "actual") && (xs.map render).eraseDups.length == xs.length
  | "rational_order" => return decide ((← pair r) - (← pair l) > 0)
  | "rational_equality" => return (← pair l) - (← pair r) == 0
  | "integer_equality" =>
    let some a := signed l | return false
    return (signed r).any (fun b => a-b == 0)
  | "strict_chain" =>
    let .array xs := vals | return false
    if xs.length ≤ 1 then return false
    let some ns := xs.mapM numeric | throw "unsupported strict-chain subtraction"
    return ((ns.zip ns.tail).map (fun (a,b) => b-a)).min?.any (fun n => decide (n > 0))
  | "all_unique" =>
    let .array xs := vals | return false
    return !xs.isEmpty && (xs.map render).eraseDups.length == xs.length
  | "all_at_least" =>
    let some bound := signed (get row "bound") | return false
    let .array xs := vals | return false
    if xs.isEmpty then return false
    let some ns := xs.mapM numeric | throw "unsupported minimum"
    return ns.min?.any (fun n => decide (n ≥ bound))
  | "successor_trace" =>
    let .array xs := vals | return false
    return (xs.mapM signed).any fun ns => !ns.isEmpty && ns.tail == (ns.take (ns.length-1)).map (·+1)
  | "finite_product_count" =>
    let .array xs := get row "axes" | return false
    let some n := signed (get row "expected") | return false
    return (xs.mapM signed).any fun ns => ns.all (fun v => decide (v > 0)) && ns.foldl (·*·) 1 == n
  | "factorial_table" =>
    let .array xs := vals | return false
    return (xs.mapM signed).any fun ns => ns.all (fun n => decide (n > 0)) && factorialTable (ns.map Int.toNat)
  | "bool_word_roundtrip" => return (signed (get row "maximum_length")).any fun n => n ≥ 0 && roundtrip n.toNat
  | "ramsey_k6_two_colour" => return ramsey
  | "implication_tautology" => return [false,true].all fun p => [false,true].all fun q => !(p && (!p || q) && !q)
  | "contradiction_tautology" => return ![false,true].any fun p => p && !p
  | _ => return false

def axioms := ["propext","Classical.choice","Quot.sound"]
def validity (r : Value) : Except String Bool := do
  match ← str r "kind" with
  | "exact_list" => return sameValue (get r "expected") (get r "actual") && sameValue (get r "actual") (.array (axioms.map Value.text))
  | "zero_nonzero_contradiction" => return numeric (get r "required") == some 0 && numeric (get r "observed") == some (.ofNat axioms.length)
  | "token_coverage" =>
    let .array xs := get r "required" | return false
    return !xs.isEmpty && sameValue (.array xs) (get r "observed") && xs.length == (xs.map render).eraseDups.length
  | "distinct_identity" =>
    let .text a := get r "left" | return false
    let .text b := get r "right" | return false
    return a != b
  | "all_false" =>
    let .array xs := get r "values" | return false
    return xs.length == 2 && xs.all (fun x => numeric x == some 0)
  | _ => return false

end SFT.MathematicsTranslation.ObligationIndependentChecks
