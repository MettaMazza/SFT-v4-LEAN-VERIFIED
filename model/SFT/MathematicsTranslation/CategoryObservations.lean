import SFT.Host.ListIndex
import SFT.MathematicsTranslation.DynamicsObservations
namespace SFT.MathematicsTranslation.Category
def compose (f g : List Nat) := f.map fun x => (SFT.Host.ListIndex.get! g (x-1))
def maps {α} (codomain : List α) : Nat → List (List α)
 | 0 => [[]]
 | n+1 => codomain.flatMap fun x => (maps codomain n).map (x::·)
def curry (t : List Nat) (a b : Nat) := (List.range a).map fun i => (List.range b).map fun j => (SFT.Host.ListIndex.get! t (i*b+j))
def classes (f g : List Nat) :=
 let vs := Dynamics.sorted ((f++g).eraseDups)
 let edges := f.zip g
 let links := vs.map fun v => (v,vs.filter fun w => w == v || edges.contains (v,w) || edges.contains (w,v))
 let lookup := fun (table : List (Nat × List Nat)) (v : Nat) => (table.lookup v).getD []
 let update := fun (table : List (Nat × List Nat)) (v : Nat) =>
   let closure := Dynamics.sorted (((lookup table v).flatMap (lookup table)).eraseDups)
   table.map fun (k,s) => (k,if k==v then closure else s)
 let result := (List.range vs.length).foldl (fun table _ => vs.foldl update table) links
 (vs.map (lookup result)).eraseDups
def observation : Nat → Bool
 | 1 => ("A","B").2 == ("B","C").1 && ("A","B").2 != ("A","C").1
 | 2 =>
   let f := [2,1]
   let g := [1,2]
   let h := [2,1]
   let idMap := [1,2]
   compose idMap f == f && compose f idMap == f && compose (compose f g) h == compose f (compose g h)
 | 3 => [1,2,3].all fun x => 2*(x+1) == (fun y => 2*y) (x+1)
 | 4 => [1,2].all fun x => 2*(x+1) == 2*x+2
 | 5 => ([1,2].all fun a => [3,4].all fun b => (a,b) == ((a,b).1,(a,b).2)) &&
   [("left",1),("left",2),("right",3),("right",4)].eraseDups.length == 4
 | 6 =>
   let f := [1,2,3]
   let g := [1,3,3]
   ([1,2,3].filter fun x => (SFT.Host.ListIndex.get! f (x-1)) == (SFT.Host.ListIndex.get! g (x-1))) == [1,3] && classes f g == [[1],[2,3]]
 | 7 =>
   let ts := maps [1,2] 4
   ts.length == 16 && (ts.map fun t => curry t 2 2).eraseDups.length == 16
 | 8 => [([1],[2],[3]),([1,2],[3,4],[5])].all fun (a,b,c) =>
    (a++b)++c == a++(b++c) && a++[] == a && []++a == a
 | 9 => (maps [1,2] 2).length == 4 && (maps [1,2] 4).all fun t => (curry t 2 2).flatten == t
 | 10 =>
   let fam := [["x"],["y","z"]]
   let pairs := [(1,"x"),(2,"y"),(2,"z")]
   pairs.length == 3 && pairs.all fun (i,v) => (SFT.Host.ListIndex.get! fam (i-1)).contains v
 | 11 => ((maps ["a","b"] 3).filter fun g => [(SFT.Host.ListIndex.get! g 0),(SFT.Host.ListIndex.get! g 1)] == ["a","b"] &&
   [(SFT.Host.ListIndex.get! g 1),(SFT.Host.ListIndex.get! g 2)] == ["b","a"]) == [["a","b","a"]]
 | 12 => ([1]++[2,3])++[4,5] == [1]++([2,3]++[4,5]) && [1,2,3,4,5].length == 5
 | _ => false
def independentWitness := observation
end SFT.MathematicsTranslation.Category
