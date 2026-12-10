import SFT.Historical.Search
namespace HistoricalGenerated
open HistoricalDerivation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def names := #["","one_val","two_val","three_val","four_val","five_val","six_val","seven_val","eight_val","nine_val","ten_val"]

def factors (n : Nat) : Option (List String) := Id.run do
 let mut v := n
 let mut out := []
 for d in [2,3,5,7] do
   while v > 1 && v%d == 0 do
     out := names[d]! :: out
     v := v/d
 return if v == 1 then some out.reverse else none

def numeral : Nat → Nat → String
 | 0,_ => ""
 | fuel+1,n =>
   if n ≤ 10 then names[n]!
   else match factors n with
   | some fs => String.intercalate " * " fs
   | none =>
     let t := numeral fuel (n/10)
     let m := (if t.contains "+" then "(" ++ t ++ ")" else t) ++ " * ten_val"
     if n%10 == 0 then m else m ++ " + " ++ names[n%10]!

def num (n : Nat) := numeral (n+1) n

inductive Op where
 | unit
 | hypothesis (x : Part)
 | fold (i : Nat)
 | take (i j : Nat)

instance : Inhabited Op := ⟨.unit⟩
def emit : Proof → Array Op → Array Op
 | .unit,ops => ops.push .unit
 | .hypothesis x,ops => ops.push (.hypothesis x)
 | .fold a,ops => let s := emit a ops
                  s.push (.fold s.size)
 | .take a b,ops => let s := emit a ops
                    let t := emit b s
                    t.push (.take s.size t.size)

def readRef : List Part → Nat → Option Part
 | [],_ => none
 | _,0 => none
 | x::_,1 => some x
 | _::xs,n+2 => readRef xs (n+1)

def execute (fuel : Nat) (xs : List Part) : Op → Option Part
 | .unit => some one
 | .hypothesis x => verify fuel (.hypothesis x)
 | .fold i => do return foldPart (← readRef xs i)
 | .take i j => do (takePart (← readRef xs i) (← readRef xs j)).toOption

def runList (fuel : Nat) : List Op → List Part → Option Part
 | [],xs => readRef xs xs.length
 | op::ops,xs => match execute fuel xs op with
   | none => none
   | some x => runList fuel ops (xs ++ [x])

def run (fuel : Nat) (ops : Array Op) := runList fuel ops.toList []

def header := ["    from fractions import Fraction",
 "    from sftoe.core import SmithianValue, fold, take, ONE, cast_out",
 "    from sftoe.proof import verify_value","",
 "    # Define basic integer constants without zero character",
 "    one_val = 1","    two_val = 2","    three_val = 3","    four_val = 2 * 2",
 "    five_val = 5","    six_val = 2 * 3","    seven_val = 7","    eight_val = 2 * 4",
 "    nine_val = 3 * 3","    ten_val = 2 * 5",""]

def render (ops : Array Op) : String := Id.run do
 let mut lines := ("def derived_proof():" :: header).toArray
 for i in [:ops.size] do
   let v := s!"v_{i+1}"
   let rhs := match ops[i]! with
    | .unit => "ONE"
    | .hypothesis x => s!"SmithianValue(Fraction({num x.numerator}, {num x.denominator}))\n    verify_value({v})"
    | .fold a => s!"fold(v_{a})"
    | .take a b => s!"take(v_{a}, v_{b})"
   lines := lines.push s!"    {v} = {rhs}"
 return String.intercalate "\n" (lines.toList ++ ["",s!"    return v_{ops.size}"])

theorem badReferences : runList 4 [.unit,.fold 0] []=none ∧ runList 4 [.fold 1] []=none ∧
 runList 4 [.unit,.take 1 1] []=none := ⟨rfl,rfl,rfl⟩
end HistoricalGenerated
