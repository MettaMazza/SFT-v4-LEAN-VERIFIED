import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.Geometry
abbrev Point := Nat × Nat
abbrev QPoint := Rat × Rat
def square (xs : List Nat) : List Point := xs.flatMap fun x => xs.map fun y => (x,y)
def add (a b : Point) : Point := (a.1+b.1,a.2+b.2)
def mid (a b : Point) : QPoint := ((a.1+b.1 : Rat)/2,(a.2+b.2 : Rat)/2)
def gap (a b : Nat) := max a b - min a b
def dist (a b : Point) := (gap a.1 b.1)^2 + (gap a.2 b.2)^2
def shoe (ps : List Point) : Point :=
 let es := ps.zip (ps.drop 1 ++ ps.take 1)
 ((es.map fun (p,q) => p.1*q.2).sum,(es.map fun (p,q) => p.2*q.1).sum)
def fano := [[1,2,3],[1,4,5],[1,6,7],[2,4,6],[2,5,7],[3,4,7],[3,5,6]]
def uniqueLine := ((square (List.range' 1 7)).filter fun (x,y) => x<y).all fun (x,y) =>
 (fano.filter fun l => l.contains x && l.contains y).length == 1
def nearest := ([(1,1),(3,3),(5,5)] : List Point).foldl (fun p q =>
 if dist q (2,2) < dist p (2,2) then q else p) (1,1)
def orientation := shoe [(1,1),(3,1),(2,3)]
def symmetries :=
 let pts := square [1,3]
 ([false,true].flatMap fun sw => [false,true].flatMap fun rx => [false,true].map fun ry =>
   pts.map fun (x,y) =>
     let u := if rx then 4-x else x
     let v := if ry then 4-y else y
     if sw then (v,u) else (u,v)).eraseDups

def observation : Nat → Bool
 | 1 => shoe [(1,1),(2,2),(3,3)] == (11,11)
 | 2 => dist (1,1) (4,5) == 25
 | 3 =>
   let m := mid (1,1) (3,5)
   (m.1+2,m.2+1) == mid (add (1,1) (2,1)) (add (3,5) (2,1))
 | 4 => fano.length == 7 && fano.all (fun l => l.length == 3) && uniqueLine
 | 5 => decide ((1/2 : Rat) ≤ 1 ∧ (2 : Rat) > 1)
 | 6 => shoe [(1,1),(2,1),(2,2),(1,2)] == (10,8)
 | 7 => 8+6 == 12+2
 | 8 => (square (List.range' 1 3)).contains (2,2) && nearest == (1,1)
 | 9 => decide (orientation.1 > orientation.2) && mid (1,1) (3,3) == mid (1,3) (3,1) &&
   mid (1,3) (3,1) == (2,2)
 | 10 => ((square (List.range' 1 6)).filter fun (x,y) => x*y == 6) == [(1,6),(2,3),(3,2),(6,1)]
 | 11 => (square [1,2]).all fun a => (square [1,2]).all fun b =>
   dist a b == dist (add a (2,3)) (add b (2,3))
 | 12 => ((List.range 4).map fun _ => (1/2 : Rat)).sum == 2
 | 13 => (3-1)+(3-1) == 4
 | 14 => ((List.range 4).map fun n => 3^n) == [1,3,9,27]
 | 15 => (square (List.range' 1 3)).length == 9
 | 16 => symmetries.length == 8
 | _ => false

def independentWitness : Nat → Bool
 | 4 => uniqueLine
 | 8 => nearest == (1,1)
 | 9 => decide (orientation.1 > orientation.2) && mid (1,1) (3,3) == (2,2)
 | i => observation i
end SFT.MathematicsTranslation.Geometry
