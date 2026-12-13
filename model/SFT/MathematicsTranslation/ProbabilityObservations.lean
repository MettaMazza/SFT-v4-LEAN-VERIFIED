import SFT.MathematicsTranslation.AnalysisObservations
import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.Probability
def choose : Nat → Nat → Nat
 | _,0 => 1
 | 0,_+1 => 0
 | n+1,k+1 => choose n k + choose n (k+1)
def words : Nat → List (List Nat)
 | 0 => [[]]
 | n+1 => [1,2].flatMap fun x => (words n).map (x::·)
def likelihood (p q : Rat) := p*p*p*q
def rate : Rat := (2/3)*(3/6)/(4/6)
def q14 : Rat := 1/4
def q12 : Rat := 1/2
def q34 : Rat := 3/4
def errors := (2/8 : Rat) == 1/4
def observation : Nat → Bool
 | 1 => (2/4 : Rat) == 1/2
 | 2 => (2/4 : Rat) == rate && rate == 1/2
 | 3 => (1/6 : Rat) == (1/2)*(1/3)
 | 4 => ((List.range' 1 4).map fun (x : Nat) => (x : Rat)/4).sum == 5/2
 | 5 => ((List.range' 1 4).map fun (x : Nat) => let dx := Analysis.distance x (5/2); q14*(dx*dx)).sum == 5/4
 | 6 => ((List.range 4).map (choose 3)) == [1,3,3,1] &&
   ((List.range 4).map fun k => (choose 3 k : Rat)/8).sum == 1
 | 7 => (List.range' 1 8).all fun n =>
   let ws := words n
   ((ws.map (List.count 2)).sum : Rat)/(n*ws.length) == 1/2
 | 8 => (List.range' 2 7).all fun n => decide ((2 : Rat)/((2^n : Nat) : Rat) ≤ 1/(n : Rat))
 | 9 => (List.range 5).all fun k => ((words 4).filter fun w => w.count 2 == k).length == choose 4 k
 | 10 =>
   let rows := [(q14,likelihood q14 q34),(q12,likelihood q12 q12),(q34,likelihood q34 q14)]
   ((rows.filter fun p => decide (p.2*2 ≥ (rows.map Prod.snd).max?.get!)).map Prod.fst) == [q12,q34]
 | 11 => errors && errors
 | 12 => likelihood q34 q14 / likelihood q12 q12 == 27/16
 | 13 =>
   let a := (1/3)*q34
   let b := (2/3)*q14
   (a/(a+b),b/(a+b)) == (3/5,2/5)
 | 14 =>
   let table := [[q12,q12],[(1/3 : Rat),2/3]]
   ([1,2].flatMap fun a => [1,2].map fun b => q12*SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! table (a-1)) (b-1)).sum == 1
 | 15 => (q12+3/2)/2 == 1 && ((5/2 : Rat)+7/2)/2 == 3 && ((1+3 : Rat)/2) == 2
 | 16 => [q14,q34].sum == [q12,q12].sum && [q12,q12].sum == 1 && (q14,q34) != (q12,q12)
 | _ => false
def independentWitness (i : Nat) := if i == 11 then errors else observation i
end SFT.MathematicsTranslation.Probability
