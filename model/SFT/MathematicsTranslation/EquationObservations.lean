import SFT.MathematicsTranslation.AnalysisObservations
import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex
open scoped SFT.Host.RationalArithmetic
open SFT.Host.ListIndex (get!)
namespace SFT.MathematicsTranslation.Equation
def recurrence (seed : Nat) (step : Nat → Nat) (depth : Nat) :=
 (List.range (depth-1)).foldl (fun (xs : List Nat) _ => xs ++ [step xs.getLast!]) [seed]
def fib (depth : Nat) := (List.range (depth-2)).foldl (fun (xs : List Nat) _ =>
 xs ++ [xs.getLast! + get! xs (xs.length-2)]) [1,1]
def green (xs : List Nat) := (List.range xs.length).map fun i => (xs.take (i+1)).sum
def grid (size : Nat) (p : Nat → Nat → Bool) :=
 (List.range' 1 size).all fun x => (List.range' 1 size).all (p x)
def observation : Nat → Bool
 | 1 => recurrence 1 (2*·) 5 == [1,2,4,8,16]
 | 2 => (List.range' 1 6).all fun n => ([1,3/2,2] : List Rat).all fun x =>
   ((1+Analysis.inv n)*x-x)/Analysis.inv n == x
 | 3 => grid 3 fun i j => (i+1+j)-(i+j) == 1 && (i+j+1)-(i+j) == 1
 | 4 => grid 3 fun i j => (i+j)+(i+2+j) == 2*(i+1+j) && (i+j)+(i+(j+2)) == 2*(i+(j+1))
 | 5 => recurrence 1 (·+1) 6 == [1,2,3,4,5,6]
 | 6 =>
   let x := [1,2,4,8]
   (List.range' 1 (x.length-1)).all fun n => get! x n == 1+(x.take n).sum
 | 7 => grid 4 fun a b => 2^(a+b) == 2^a*2^b
 | 8 => fib 6 == [1,1,2,3,5,8]
 | 9 => green [1,0,2,0] == [1,1,3,3] && [1,0,2,0] == [1,1-1,3-1,3-3]
 | 10 => [2,3].sum == [3,2].sum && [3,2].sum == 5
 | 11 => Analysis.halfContracts
 | 12 => recurrence 2 (fun x => x*x) 5 == [2,4,16,256,65536]
 | _ => false
def independentWitness (i : Nat) := if i == 6 then
 (List.range' 1 3).all fun n => get! [1,2,4,8] n == 1+([1,2,4,8].take n).sum else observation i
end SFT.MathematicsTranslation.Equation
