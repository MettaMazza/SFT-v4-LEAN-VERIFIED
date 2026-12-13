import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex
import SFT.MathematicsTranslation.OrderObservations
import SFT.MathematicsTranslation.CalculusObservations
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.Optimization
abbrev Point := Nat × Nat
def cartesian (v : List Nat) : Nat → List (List Nat)
 | 0 => [[]]
 | n+1 => v.flatMap fun x => (cartesian v n).map (x::·)
def cube (n : Nat) := List.range' 1 n
def pareto (ps : List Point) := ps.filter fun p => !(ps.any fun q =>
 q != p && decide (q.1 ≤ p.1 ∧ q.2 ≤ p.2))
def linear := (((cartesian (cube 3) 2).map List.sum).filter (· ≤ 4)).max?
def knapsack :=
 let score := fun (items costs : List Nat) => (items.map fun i => (SFT.Host.ListIndex.get! costs i)).sum
 let ss := (Order.subsets (List.range 3)).filter fun s => score s [1,2,3] ≤ 3
 let rows := ss.map fun s => (s,score s [2,3,4])
 rows.foldl (fun p q => if p.2 < q.2 then q else p) rows.head!
def pathMinimum :=
 let paths := (cartesian (cube 6) 3).filter fun xs => xs.sum == 6
 let energy := fun (xs : List Nat) => (xs.map fun v => v*v).sum
 paths.filter fun p => some (energy p) == (paths.map energy).min?
def controls :=
 let wins := fun (n : Nat) => (cartesian [1,2] n).filter fun p => 1+p.sum == 5
 let least := ((cube 4).filter fun n => !(wins n).isEmpty).min?
 (cube 4).flatMap fun n => (wins n).filter fun _ => some n == least
def pay (r c : Nat) : Point := SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! [[(2,2),(1,3)],[(3,1),(2,2)]] (r-1)) (c-1)
def equilibria := ([1,2].flatMap fun r => [1,2].map fun c => (r,c)).filter fun (r,c) =>
 some (pay r c).1 == ([1,2].map fun x => (pay x c).1).max? &&
 some (pay r c).2 == ([1,2].map fun y => (pay r y).2).max?
def observation : Nat → Bool
 | 1 => ((cube 4).filter (· ≥ 2)).min? == some 2
 | 2 => [4,1,3,2].min? == some 1 && [4,1,3,2].max? == some 4
 | 3 => pareto [(1,4),(2,2),(4,1),(3,3)] == [(1,4),(2,2),(4,1)]
 | 4 => linear == some 4
 | 5 => knapsack == ([0,1],5)
 | 6 => Calculus.observation 11
 | 7 =>
   let dual := ((cube 4).map (4*·)).min?
   linear == dual && dual == some 4
 | 8 => pathMinimum == [[2,2,2]]
 | 9 => [2+1,1+1+1,1+5].min? == some 3
 | 10 => controls == [[2,2]]
 | 11 => equilibria == [(2,2)]
 | 12 => ([(1+2)/2,(2+2)/2,(3+2)/2] : List Rat) == [3/2,2,5/2]
 | 13 => min 2 2+min 1 1 == 3 && [2,1].sum == 3
 | 14 =>
   let ps := [("A",5),("B",4),("C",6)]
   ps.foldl (fun p q => if q.2 < p.2 then q else p) ps.head! == ("B",4)
 | 15 => (8/10 : Rat) == 4/5 && 8+2 == 10
 | 16 => !((cube 5).any fun x => decide (x ≤ 2 ∧ x ≥ 3)) && (cube 8).all fun b => b+1>b
 | _ => false
def independentWitness := observation
end SFT.MathematicsTranslation.Optimization
