import SFT.MathematicsTranslation.AnalysisObservations
import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.Numerical
def gap (a b : Rat) := if a ≤ b then b-a else a-b
def rounded (q : Rat) :=
 let low := q.num/(q.den : Int)
 let high := low+1
 (low,high,if q-low < high-q then low else high)
def intervalAdd (a b : Rat × Rat) := (a.1+b.1,a.2+b.2)
def intervalMul (a b : Rat × Rat) := (a.1*b.1,a.2*b.2)
def partialSum (n : Nat) := (List.range' 2 (n-1)).foldl (fun a i => a+Analysis.term i) (1/2 : Rat)
def step (x : Rat) := x+x/2
def observation : Nat → Bool
 | 1 => rounded (7/3) == (2,3,2) && gap (7/3) 2 == 1/3 && gap (7/3) 3 == 2/3
 | 2 =>
   let a : Rat × Rat := (1/2,2/3)
   let b : Rat × Rat := (1/3,1/2)
   intervalAdd a b == (5/6,7/6) && intervalMul a b == (1/6,1/3)
 | 3 => (List.range' 1 8).all fun n => partialSum n + Analysis.term n == 1
 | 4 => gap (23/10) (7/3) == 1/30 && gap (7/(23/10)) 3 == 1/23
 | 5 =>
   let x : Rat := 2
   let y : Rat := 201/100
   gap (5*x) (5*y) == 1/20 && gap (5*x) (5*y)/gap x y == 5
 | 6 => (List.range' 1 8).all fun n => Analysis.term (n+1)*2 == Analysis.term n
 | 7 => let lo : Rat := 7/5
   let hi : Rat := 3/2
   decide (lo*lo < 2 ∧ (2 : Rat) < hi*hi)
 | 8 => ((List.range' 1 8).flatMap fun x => (List.range' 1 8).filterMap fun y =>
   if x+y == 5 && x+2*y == 8 then some (x,y) else none) == [(2,3)]
 | 9 => (1/2 : Rat)*2+(1/2)*6 == 4
 | 10 => (2 : Rat)*2 == 4 && (2 : Rat)*((1+3)/2) == 4
 | 11 => (List.range 2).foldl (fun x _ => step x) 1 == 9/4
 | 12 =>
   let n := 1*3+1*2
   let d := 2*3
   n == 5 && d == 6 && n.gcd d == 1
 | _ => false
def independentWitness : Nat → Bool
 | 4 => gap (23/10) (7/3) == 1/30 && gap (70/23) 3 == 1/23
 | 11 => ([1,2] : List Nat).foldl (fun (xs : List Rat) _ => xs ++ [step xs.getLast!]) [1] == [1,3/2,9/4]
 | 12 =>
   let n : Nat := 1*3+1*2
   let d : Nat := 2*3
   (1/2 : Rat)+1/3 == (n : Rat)/d && n.gcd d == 1
 | i => observation i
end SFT.MathematicsTranslation.Numerical
