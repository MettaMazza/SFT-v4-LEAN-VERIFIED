import SFT.Host.ListIndex
import SFT.MathematicsTranslation.OrderObservations
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.Measure
def weights : List (Nat × Rat) := [(1,1/6),(2,2/6),(3,3/6)]
def weight (s : List Nat) := ((weights.filter fun p => s.contains p.1).map Prod.snd).sum
def integral (v : List Rat) := (weights.map fun (i,w) => w*(SFT.Host.ListIndex.get! v (i-1))).sum
def midpoint (n : Nat) := ((List.range' 1 n).map fun (i : Nat) => ((2*(i : Rat)-1)/(2*n))*(1/(n : Rat))).sum
def observation : Nat → Bool
 | 1 => weight [1,2,3] == 1
 | 2 => Order.everyPair Order.support fun a b => !(Order.meet a b).isEmpty ||
   weight (Order.join a b) == weight a+weight b
 | 3 => (((Order.support.filter (Order.subset [1,3])).map weight).min?) == some (4/6)
 | 4 => Order.support.all fun a => weight a == weight (Order.meet a [1,2])+weight (Order.meet a [3])
 | 5 => integral [1,2,3] == 7/3
 | 6 => (List.range' 1 8).all fun n => midpoint n == 1/2
 | 7 => (([1/3,2/3] : List Rat).flatMap fun a => ([1/4,3/4] : List Rat).map (a*·)).sum == 1 &&
   ((1/3 : Rat)*(3/4))/(1/3) == 3/4
 | 8 => (1/2 : Rat)+1/4 == 3/4
 | 9 => integral [1,2,3]+integral [3,2,1] == integral [4,4,4] && integral [4,4,4] == 4
 | 10 => (List.range' 1 8).all fun n => decide ((1 : Rat)/(n+2) < 1/(n+1))
 | _ => false
def independentWitness := observation
end SFT.MathematicsTranslation.Measure
