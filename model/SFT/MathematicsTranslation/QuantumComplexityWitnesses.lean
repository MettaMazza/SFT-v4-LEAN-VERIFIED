import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.QuantumComplexityOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumComplexityWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def component (relations : List String) : Nat → Bool
 | 1 => ["held","returned","held"].length==3
 | 2 => [2,1].sum==3 && [2,1].length==2
 | 3 => let l:=["held","returned"];(l.flatMap fun a => l.map (fun b => (a,b))).length==4
 | 4 => [("ancilla",2),("observations",1),("records",3)].lookup "records"==some 3
 | 5 => ["q1","q2","q3"].length==3
 | 6 => [2,1,2].sum==5
 | 7 => let a:=["accept","reject"].eraseDups;let b:=["accept","reject"].eraseDups;a.all b.contains && b.all a.contains
 | 8 => (3:Rat)/4==(3:Rat)/4
 | 9 => (2:Rat)/2==(1:Rat)/1
 | 10 => (0:Rat)/4==(0:Rat)/1
 | 11 => ["reject","accept","reject"].any (·=="accept")
 | 12 => [(1,1),(2,4),(3,9)].all (fun (s,c) => c≤s*s)
 | 13 => [("a","reject"),("b","accept")].lookup "b"==some "accept"
 | 14 => ["challenge","response","decision"].getLast? == some "decision"
 | 15 => [2,3,2,1].max? == some 3
 | 16 => ([6,2,3].drop 0).head? == some 6
 | 17 => ([1,2,3].map (fun n => "c-"++toString n))==["c-1","c-2","c-3"]
 | 18 => ["source","map","target"].getLast? == some "target"
 | 19 => [(2,3),(3,4)].all (fun (a,b) => a≤b)
 | 20 => ([1,2,3].map (fun d => (d,d+1))).getLast? == some (3,4)
 | 21 => ([3,4,2].zip [5,8,4]).all (fun (a,b) => a≤b)
 | 22 => let t:=[3,4,2].zip [5,8,4];t.all (fun (a,b) => a≤b) && t.any (fun (a,b) => a<b)
 | 23 => ([(1,2),(2,3),(3,4)].map (fun (w,c) => (w:Rat)/6*c)).sum == (10:Rat)/3
 | 24 => (FiniteSort.sort [(1,[2,3]),(2,[4])] (fun a b => a.1≤b.1))==[(1,[2,3]),(2,[4])]
 | 25 => ["prepare","query","observe"].length==3
 | 26 => relations.length==26
 | _ => false
end SFT.MathematicsTranslation.QuantumComplexityWitnesses
