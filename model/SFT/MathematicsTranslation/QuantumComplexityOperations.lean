import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.ReversibleKernel
import Init.Data.Rat.Basic
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumComplexityOperations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def labels := ["held","returned"]
def support := labels.flatMap fun a => labels.map (fun b => (a,b))
def inputSize {α : Type} (word : List α) := if word.isEmpty then none else some word.length
def resources (layers : List (List String)) (width : Nat) :=
 [("gate_count",(layers.map List.length).sum),("depth",layers.length),("width",width),("live_support",labels.length^width)]
def ratio (rows accepted : List String) : Option Rat := if rows.isEmpty then none else
 some (((rows.filter accepted.contains).length : Rat) / (rows.length : Rat))
def dominates (l r : List Nat) :=
 (l.zip r).all (fun (a,b) => a≤b) && (l.zip r).any (fun (a,b) => a<b)
def slices (rows : List (Nat × Nat)) :=
 (FiniteSort.sort (rows.map Prod.fst).eraseDups (fun x y => decide (x ≤ y))).map fun p => (p,rows.filterMap fun (k,v) => if k==p then some v else none)
def observation : Nat → Bool
 | 1 => inputSize ["held","returned","held"]==some 3
 | 2 => resources [["g1","g2"],["g3"]] 2==[("gate_count",3),("depth",2),("width",2),("live_support",4)]
 | 3 => support.length==4 && support.eraseDups.length==4
 | 4 => [("ancilla",2),("measurements",1),("records",3)]==[("ancilla",2),("measurements",1),("records",3)]
 | 5 => ["query-1","query-2","query-3"].length==3
 | 6 => [2,1,2].sum==5
 | 7 => ["accept","reject","accept"].all (["accept","reject"].contains ·)
 | 8 => ratio ["a","b","c","d"] ["a","b","c"]==some (3/4)
 | 9 => ratio ["a","b"] ["a","b"]==some (1/1)
 | 10 => ([("yes",(3:Rat)/4),("no",(0:Rat)/1)].lookup "no")==some (0/1)
 | 11 => let s:=["reject","accept","reject"];s.any (·=="accept") && s.length==3
 | 12 => [(1,1),(2,4),(3,9)].all (fun (s,c) => c≤s*s)
 | 13 => [("witness-a","reject"),("witness-b","accept")].lookup "witness-b"==some "accept"
 | 14 => [("challenge","held"),("response","returned"),("decision","accept")].getLast?.map Prod.snd==some "accept"
 | 15 => [2,3,2,1].max? == some 3
 | 16 => [("work",6),("depth",2),("processors",3)].lookup "work"==some 6
 | 17 => ([1,2,3].map (fun n => "circuit-"++toString n))==["circuit-1","circuit-2","circuit-3"]
 | 18 => [("source","map"),("map","target")].getLast?.map Prod.snd==some "target"
 | 19 => [(2,3),(3,4)].all (fun (l,v) => l≤v)
 | 20 => ([1,2,3].map (fun n => (n,n+1))).getLast? == some (3,4)
 | 21 => dominates [3,4,2] [5,8,4]
 | 22 => dominates [3,4,2] [5,8,4] && !dominates [5,8,4] [3,4,2]
 | 23 => ([(1,2),(2,3),(3,4)].map (fun (w,c) => (w:Rat)/6*c)).sum == (10:Rat)/3
 | 24 => slices [(1,2),(1,3),(2,4)]==[(1,[2,3]),(2,[4])]
 | 25 => ["prepare","query","observe"].length==3
 | 26 => true
 | _ => false
end SFT.MathematicsTranslation.QuantumComplexityOperations
