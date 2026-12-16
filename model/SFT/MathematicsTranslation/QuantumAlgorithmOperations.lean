import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.QuantumGateOperations
import Init.Data.Rat.Basic
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumAlgorithmOperations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open QuantumGateOperations (labels)
def flip (s : String) := if s=="held" then "returned" else "held"
def oracleRows (f : List (String × String)) := do
 let rows ← QuantumGateOperations.support.mapM (m:=Option) fun (s,t) => do
  let z ← f.reverse.lookup s
  return ((s,t),(s,if z=="returned" then flip t else t))
 guard ((rows.map Prod.snd).eraseDups.length==rows.length)
 return rows
def oracle := oracleRows [("held","held"),("returned","returned")]
def period {α : Type} [BEq α] (s : List α) :=
 ((List.range' 1 s.length).find? (fun p => s.length%p==0 && (List.range s.length).all (fun i => (s.drop i).head? == (s.drop (i%p)).head?))).getD s.length
def divisors (v : Nat) := if v<1 then none else some ((List.range' 1 v).filter (fun x => v%x==0))
def search (s : List String) (marked : String) := if s.count marked==1 then some (s.zipIdx.map (fun (x,i) => (i+1,x,x==marked))) else none
def walk (x : String) (ts : List (List (String × String))) :=
 ts.foldlM (m:=Option) (fun (y,t) (rows : List (String × String)) => do let w ← rows.reverse.lookup y;return (w,t++[w])) (x,[x])
def minimum (rows : List (String × Nat)) := do
 let sorted:=FiniteSort.sort rows (fun a b => if a.2==b.2 then SFT.Host.Text.le a.1 b.1 else decide (a.2≤b.2))
 return (← sorted.head?,sorted)
def recurrence (vs : List Nat) := do
 let v ← vs.head?
 return vs.tail.foldl (fun (t : List Nat) x => t++[min t.getLast! x]) [v]
def fractionCheck := decide ((1:Rat)/4 ≤ (1:Rat)/3 ∧ (1:Rat)/3 ≤ (1:Rat)/2)
def bounds := [(2,3,4),(4,4,6)].all (fun (l,x,u) => l≤x && x≤u)
def observation : Nat → Bool
 | 1 => [("input","held"),("step","returned"),("output","held")].getLast?.map Prod.fst==some "output"
 | 2 => oracle.any fun r => r.length==4 && (r.map Prod.snd).eraseDups.length==4
 | 3 => [("control","returned"),("target","returned"),("phase-record","phase-returned")].getLast?.map Prod.snd==some "phase-returned"
 | 4 => ((List.range 4).map (fun i => (i+1,(i%2)+1)))==[(1,1),(2,2),(3,1),(4,2)]
 | 5 => period ["held","returned","held","returned"]==2
 | 6 => period ["a","b","c","a","b","c"]==3
 | 7 => ["held","held"].eraseDups.length==1 && ["held","returned"].eraseDups.length==2
 | 8 => ((["held","returned"].zip ["returned","held"]).map (fun (a,b) => if b=="returned" then flip a else a))==["returned","returned"]
 | 9 => divisors 15==some [1,3,5,15]
 | 10 => ((search ["a","b","marked","c"] "marked").bind (fun r => (r.drop 2).head?))==some (3,"marked",true)
 | 11 => (["marked","a","marked","b"].filter (·=="marked")).length==2
 | 12 => fractionCheck
 | 13 => (walk "held" [QuantumGateOperations.swap,QuantumGateOperations.swap]).map Prod.snd==some ["held","returned","held"]
 | 14 => ["start","middle","marked"].contains "marked"
 | 15 => [("source-a","solution-a"),("source-b","solution-b")].lookup "source-b"==some "solution-b"
 | 16 => period ["mode-a","mode-b","mode-a","mode-b"]==2
 | 17 => ([("generator-a","held"),("generator-b","returned")].drop 0).head?.map Prod.fst==some "generator-a"
 | 18 => [["a","b"],["b","a"]].flatten==["a","b","b","a"]
 | 19 => (minimum [("a",3),("b",1),("c",2)]).map Prod.fst==some ("b",1)
 | 20 => [("generated_controls",4),("fitted_controls",0),("survivors",1)].lookup "fitted_controls"==some 0
 | 21 => [("initial","a"),("path","b"),("terminal","c")].getLast? == some ("terminal","c")
 | 22 => FiniteSort.sort ["returned","held","held"] SFT.Host.Text.le==["held","held","returned"]
 | 23 => FiniteSort.sort [(2,1),(1,2)] (fun a b => if a.1==b.1 then a.2≤b.2 else a.1<b.1)==[(1,2),(2,1)]
 | 24 => [("coset-a",["a","c"]),("coset-b",["b","d"])].lookup "coset-a"==some ["a","c"]
 | 25 => recurrence [4,3,5,2]==some [4,3,3,2]
 | 26 => ((labels.flatMap fun a => labels.flatMap fun b => labels.map (fun c => [a,b,c])).length==8) && ["registered-observation"].length==1
 | 27 => [("classical-pre","canonical-input"),("quantum-core","trace"),("classical-post","decoded-output")].getLast?.map Prod.fst==some "classical-post"
 | 28 => let a:=(3,5);let b:=(5,8);if a.1==b.1 then a.2<b.2 else a.1<b.1
 | 29 => bounds
 | 30 => true
 | _ => false
end SFT.MathematicsTranslation.QuantumAlgorithmOperations
