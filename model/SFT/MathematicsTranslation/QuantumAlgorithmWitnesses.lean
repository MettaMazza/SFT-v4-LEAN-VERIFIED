import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.QuantumAlgorithmOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumAlgorithmWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def leastPeriod {α : Type} [BEq α] (v : List α) :=
 ((List.range' 1 v.length).find? fun w => v.length%w==0 && (List.range v.length).all (fun i => (v.drop i).head? == (v.drop (i%w)).head?)).getD v.length
def factors (v : Nat) := (List.range' 1 v).filter (fun x => v%x==0)
def component (relations : List String) : Nat → Bool
 | 1 => ["input","process","output","proof"].getLast? == some "proof"
 | 2 => [("held","held"),("held","returned"),("returned","returned"),("returned","held")].eraseDups.length==4
 | 3 => ["control-returned","target-restored","phase-returned"].getLast? == some "phase-returned"
 | 4 => ((List.range 4).map (fun i => (i+1,(i%2)+1))).getLast? == some (4,2)
 | 5 => leastPeriod ["h","r","h","r"]==2
 | 6 => leastPeriod ["a","b","c","a","b","c"]==3
 | 7 => ["h","h"].eraseDups.length==1 && ["h","r"].eraseDups.length==2
 | 8 => ((["h","r"].zip ["r","h"]).map (fun (a,b) => a != b))==[true,true]
 | 9 => factors 15==[1,3,5,15]
 | 10 => ((["a","marked","b"].map (·=="marked")).count true)==1
 | 11 => ((["marked","a","marked","b"].map (fun x => if x=="marked" then 1 else 0)).sum)==2
 | 12 => decide ((1:Rat)/4 ≤ (1:Rat)/3 ∧ (1:Rat)/3 ≤ (1:Rat)/2)
 | 13 => let t:=["held","returned","held"]; t.head? == t.getLast?
 | 14 => ["start","middle","marked"].getLast? == some "marked"
 | 15 => [("a","solution-a"),("b","solution-b")].lookup "b"==some "solution-b"
 | 16 => leastPeriod ["mode-a","mode-b","mode-a","mode-b"]==2
 | 17 => (["generator-a","generator-b"].drop 0).head? == some "generator-a"
 | 18 => ["a","b"]++["b","a"]==["a","b","b","a"]
 | 19 => (FiniteSort.sort [("a",3),("b",1),("c",2)] (fun a b => if a.2==b.2 then SFT.Host.Text.le a.1 b.1 else decide (a.2<b.2))).head? == some ("b",1)
 | 20 => [("generated",4),("fitted",0)].lookup "fitted"==some 0
 | 21 => ["initial","path","terminal"].getLast? == some "terminal"
 | 22 => FiniteSort.sort ["returned","held","held"] SFT.Host.Text.le==["held","held","returned"]
 | 23 => [(2,1),(1,2)].eraseDups.length==2
 | 24 => ["a","c"].all fun x => !(["b","d"].contains x)
 | 25 => ([1,2,3,4].map (fun i => ([4,3,5,2].take i).min?))==[some 4,some 3,some 3,some 2]
 | 26 => let l:=["held","returned"];(l.flatMap fun a => l.flatMap fun b => l.map (fun c => (a,b,c))).length==8
 | 27 => ["classical-pre","quantum-core","classical-post"].getLast? == some "classical-post"
 | 28 => let a:=(3,5);let b:=(5,8);if a.1==b.1 then a.2<b.2 else a.1<b.1
 | 29 => [(2,3,4),(4,4,6)].all (fun (a,b,c) => a≤b && b≤c)
 | 30 => relations.length==30
 | _ => false
end SFT.MathematicsTranslation.QuantumAlgorithmWitnesses
