import SFT.MathematicsTranslation.FormalComputationObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.FormalComputationReconstruction
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation
def parity (w : Word) := w.foldl (fun state label => if label=="a" then (if state=="even" then "odd" else "even") else state) "even"
def trees (width : Nat) := Id.run do
 let mut ns : List Nat := [0]
 for n in List.range' 1 width do
  let sum := ((List.range' 1 (n-1)).map (fun k => (ns.drop (k)).head! * (ns.drop (n-k)).head!)).sum
  ns := ns++[if n==1 then 1 else sum]
 return (ns.drop (width)).head!
def component : Nat → Bool
 | 1 => let encoded := ("q",["a","b","a"],"middle")
        encoded==("q",["a","b","a"],"middle") && [0,1,2].length==3
 | 2 => let r : List (String × Word) := [("s",["t"]),("t",["u"])]
        (r.map Prod.fst).eraseDups==["s","t"] && (r.lookup "u").isNone
 | 3 => let cycle := ["r","s","r"]; !["accept"].any ["reject"].contains && cycle.head?==cycle.getLast?
 | 4 => let a : Language := [["a"],["b"]]; let b : Language := [["b"],["c"]]
        equalSet (union a b) [["a"],["b"],["c"]] && equalSet (a.filter b.contains) [["b"]] && equalSet (a.filter (fun x => !b.contains x)) [["a"]]
 | 5 => let lang : Language := [["a"],["b"]]; equalSet (concat lang lang) (Representation.words alphabet 2) && ([[]] : Language).contains []
 | 6 => trees 3==2
 | 7 => [1,2,3,4].all (fun n => trees n≥1) && parity ["a"]=="odd"
 | 8 => (List.range 4).all fun n => (Representation.words alphabet n).all fun w => (parity w=="even")==(w.count "a"%2==0)
 | 9 => ["a","b","a"].map (fun x => [("a","x"),("b","y")].lookup x)==[some "x",some "y",some "x"]
 | 10 => let word := ["a","b","c"]; word.reverse==["c","b","a"] && word.drop 1==["b","c"]
 | 11 => ends ["a","b","a","b"] [(["a","b"],["b","a"])] [["b","b","a","a"]]
 | 12 => ends ["a","a","a"] [(["a","a"],["a"])] [["a"]]
 | 13 => (["a","b","c"].foldl (fun v _ => v++["x"]) [])==["x","x","x"]
 | 14 => let seq := ["a","a","b","a"]
         let pos := (List.range' 1 seq.length).find? fun i => (seq.drop (i-1)).head?==some "b"
         ["s"]++["a","b"].map (fun _ => "x")==["s","x","x"] && pos.map seq.take==some ["a","a","b"]
 | _ => false
end SFT.MathematicsTranslation.FormalComputationReconstruction
