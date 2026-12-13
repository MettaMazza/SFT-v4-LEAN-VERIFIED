import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex
open scoped SFT.Host.RationalArithmetic
open SFT.Host.ListIndex (get!)
namespace SFT.MathematicsTranslation.Analysis
abbrev Pair := Nat × Nat
def norm (p : Pair) : Pair := (p.1-min p.1 p.2,p.2-min p.1 p.2)
def plus (p q : Pair) := norm (p.1+q.1,p.2+q.2)
def flip (p : Pair) : Pair := (p.2,p.1)
def half (p : Pair) : Pair := (p.1/2,p.2/2)
def transform (v : Pair × Pair) := (plus v.1 v.2,plus v.1 (flip v.2))
def inverse (v : Pair × Pair) := (half (plus v.1 v.2),half (plus v.1 (flip v.2)))
def conv (a b : List Nat) :=
 (List.range a.length).map fun i => ((List.range a.length).map fun j =>
   get! a j * get! b ((i+a.length-j)%a.length)).sum
def inv (n : Nat) : Rat := 1/(n : Rat)
def term (k : Nat) := inv (2^k)
def distance (a b : Rat) := max a b - min a b
def seq (n : Nat) := 1+inv n
def halfContracts :=
 let xs : List Rat := [1/4,1/2,3/4,1]
 xs.all fun x => xs.all fun y => distance ((x+1)/2) ((y+1)/2) == distance x y/2
def observation : Nat → Bool
 | 1 => (List.range' 1 7).all fun n => decide (seq (n+1) < seq n)
 | 2 => (List.range' 1 6).all fun k =>
   let tail := List.range' k (9-k)
   tail.all fun m => tail.all fun n => decide (distance (seq m) (seq n) ≤ inv k)
 | 3 => (List.range' 1 8).all fun n => decide (1 ≤ seq n)
 | 4 => (List.range' 1 8).all fun n => ((List.range' 1 n).map term).sum + term n == 1
 | 5 => ((List.range 5).map term).sum == 31/16
 | 6 => ([0,1].flatMap fun x => [0,1].flatMap fun y => [0,1].map fun z => (x,y,z)).length == 8
 | 7 => [1,2,3].sum == 6 && decide (distance 1 3 ≤ distance 1 2 + distance 2 3)
 | 8 => (List.range' 1 4).all fun x => (List.range' 1 4).all fun y => [2*x,2*y].sum == 2*[x,y].sum
 | 9 => norm (1+1,2+2) == (0,2)
 | 10 => inverse (transform ((3,0),(1,0))) == ((3,0),(1,0))
 | 11 => conv [1,2,3] [1,0,0] == [1,2,3]
 | 12 => 0 == 1*0+0*1 && (3,2) == (3*1+2*0,3*0+2*1)
 | 13 => (1/3 : Rat)*1+(2/3)*2 == 5/3
 | 14 => halfContracts && ((1 : Rat)+1)/2 == 1
 | 15 => norm (1,1) == (0,0) && 1+1 == 2
 | 16 => 1+4 == 5 && 2*1+3*4 == 14
 | _ => false
def independentWitness : Nat → Bool
 | 8 => (List.range' 1 4).all fun x => (List.range' 1 4).all fun y => 2*x+2*y == 2*(x+y)
 | 9 => norm (2,4) == (0,2)
 | 12 => 1*0+0*1 == 0 && (3,2) == (3*1+2*0,3*0+2*1)
 | 13 => (1/3 : Rat)+4/3 == 5/3
 | 14 => halfContracts
 | 16 => 1+4 == 5 && 2+12 == 14
 | i => observation i
end SFT.MathematicsTranslation.Analysis
