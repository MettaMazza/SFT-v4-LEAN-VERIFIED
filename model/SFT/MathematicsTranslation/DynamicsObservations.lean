import SFT.MathematicsTranslation.AnalysisObservations
import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex
open scoped SFT.Host.RationalArithmetic
open SFT.Host.ListIndex (get!)
namespace SFT.MathematicsTranslation.Dynamics
def orbit {α} (init : α) (step : α → α) : Nat → List α
 | 0 => [init]
 | n+1 => init :: orbit (step init) step n
def transition (x : Nat) := get! [2,3,2,4] (x-1)
def rotate (w : List Nat) := w.drop 1 ++ w.take 1
def insert (x : Nat) : List Nat → List Nat
 | [] => [x]
 | y::ys => if x ≤ y then x::y::ys else y::insert x ys
def sorted (xs : List Nat) := xs.foldr insert []
def invariant := sorted (([2,3].map transition).eraseDups) == [2,3]
def observation : Nat → Bool
 | 1 => orbit 1 transition 4 == [1,2,3,2,3]
 | 2 => ([1,2,3,4].filter fun x => transition x == x) == [4] &&
   transition (transition 2) == 2 && transition 2 != 2
 | 3 => get! (orbit 2 transition 2) 2 == 2 && get! (orbit 4 transition 1) 1 == 4
 | 4 => invariant && [2,3].eraseDups.length == 2
 | 5 => ([1/4,1/2,3/2,2] : List Rat).all fun x => Analysis.distance ((x+1)/2) 1 == Analysis.distance x 1 / 2
 | 6 => [1].eraseDups.length == 1 && [1,2].eraseDups.length == 2
 | 7 =>
   let w := [1,1,2,2]
   rotate (rotate (rotate (rotate w))) == w && sorted (rotate w) == sorted w
 | 8 =>
   let a := [1,1,1,1]
   let b := [1,1,1,2]
   (List.range 3).all (fun k => (get! (orbit a rotate 2) k).head! == (get! (orbit b rotate 2) k).head!) &&
   (get! (orbit a rotate 3) 3).head! != (get! (orbit b rotate 3) 3).head!
 | 9 => ((1+3 : Rat)/2) == (3+1)/2 && ((3+1 : Rat)/2) == 2
 | 10 => [[1,2],[2,3],[3,5]].all fun x => x.reverse.reverse == x && x.reverse.sum == x.sum
 | 11 =>
   let f := [1,1,2,2]
   f.eraseDups.length == 2 && (([1,2,3,4].map fun x => (get! f (x-1),if [1,3].contains x then 1 else 2)).eraseDups.length == 4)
 | 12 => orbit ((1,3) : Nat × Nat) Prod.swap 2 == [(1,3),(3,1),(1,3)] && [1,3].sum == [3,1].sum
 | _ => false
def independentWitness (i : Nat) := if i == 4 then invariant else observation i
end SFT.MathematicsTranslation.Dynamics
