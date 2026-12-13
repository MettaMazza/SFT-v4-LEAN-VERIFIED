import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.Calculus
def delta (xs : List Int) := xs.tail.zipWith (· - ·) xs
def repeated (xs : List Int) : Nat → List Int
 | 0 => xs
 | n+1 => delta (repeated xs n)
def inv (n : Nat) : Rat := 1/(n : Rat)
def shrink := (List.range' 1 7).all fun n => decide (inv (n+1) < inv n)
def energy (x : Nat) := (max x 3-min x 3)^2
def observation : Nat → Bool
 | 1 => delta [1,4,9,16] == [3,5,7]
 | 2 => repeated [1,8,27,64,125] 3 == [6,6]
 | 3 => (List.range' 1 5).sum == 15
 | 4 => 1+(delta [1,4,9,16]).sum == 16
 | 5 => 3*1+3*1 == 6
 | 6 => shrink
 | 7 => (List.range' 1 8).all fun n => (4*n+1 : Rat)/n == 4+inv n
 | 8 => (List.range' 2 7).all fun n =>
   let lo := (n-1 : Rat)/(2*n)
   let hi := (n+1 : Rat)/(2*n)
   decide (lo ≤ 1/2 ∧ 1/2 ≤ hi ∧ hi-lo = inv n)
 | 9 => 3*1 == 3 && 2*1 == 2
 | 10 => 1+1 == 3-1
 | 11 =>
   let xs := List.range' 1 5
   (xs.filter fun x => some (energy x) == (xs.map energy).min?) == [3]
 | 12 => shrink
 | _ => false
def independentWitness (i : Nat) := if i == 2 then
 delta (delta (delta [1,8,27,64,125])) == [6,6] else observation i
end SFT.MathematicsTranslation.Calculus
