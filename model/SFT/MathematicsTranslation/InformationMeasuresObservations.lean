import SFT.Host.ListIndex
import SFT.MathematicsTranslation.FiniteSourcesObservations
namespace SFT.MathematicsTranslation.InformationMeasures
def pairs {α} : List α → List (α × α)
 | [] => []
 | x::xs => xs.map (x,·) ++ pairs xs
def classMap {α} [BEq α] (classes : List (List α)) : Except String (List (α × Nat)) := do
 if classes.isEmpty then throw "an observation partition requires classes"
 let rows := classes.zipIdx.flatMap fun (c,i) => c.map (·,i+1)
 let keys := rows.map Prod.fst
 if keys.eraseDups.length != keys.length then throw "partition classes overlap"
 return rows
def retained {α} [BEq α] (forms : List α) (classes : List (List α)) : Except String (List (α × α)) := do
 let m ← classMap classes
 if !Representation.sameSet (m.map Prod.fst) forms then throw "partition must cover the complete support"
 return (pairs forms).filter fun (a,b) => m.lookup a != m.lookup b
def closed {α} [BEq α] (forms : List α) (cs : List (List α)) := do
 let r ← retained forms cs
 return (pairs forms).filter (!r.contains ·)
def wordSupport (a : List String) (n : Nat) : Except String (List (List String)) :=
 if a.isEmpty || n < 1 then .error "word support requires a positive alphabet and position count"
 else .ok (Representation.words a n)
abbrev Word := List String
abbrev Obs := List (Word × String)
def signatures (fs : List Word) (obs : List Obs) :=
 fs.map fun f => (f,obs.map fun o => (o.lookup f).get!)
def distinguishes (fs : List Word) (obs : List Obs) :=
 let vals := (signatures fs obs).map Prod.snd
 vals.length == vals.eraseDups.length && vals.eraseDups.length == fs.length
def descriptionLength (ts grammar : Word) : Except String Nat :=
 if ts.all grammar.contains then .ok ts.length else .error "description contains an unregistered token"
def minimal (target : Word) (ps : List (String × Nat × Word)) :=
 let selected := ps.filter (fun p => p.2.2 == target)
 match (selected.map (fun p => p.2.1)).min? with
 | none => []
 | some least => (selected.filter (fun (p : String × Nat × Word) => p.2.1 == least)).map Prod.fst
def forms := ["a","b","c","d"]
def fine := forms.map ([·])
def middle := [["a","b"],["c"],["d"]]
def coarse := [["a","b"],["c","d"]]
def one := [forms]
def lr := ["L","R"]
def ws (n : Nat) := ((wordSupport lr n).toOption.getD [])
def obs := (List.range 3).map fun i => (ws 3).map fun w => (w,(SFT.Host.ListIndex.get! w i))
def prog := [("literal",5,["a","b","a"]),("repeat",2,["a","a","a"]),("alternate",3,["a","b","a"])]
def ts := ["emit","a","then","b"]
def grammar := ["emit","a","b","then"]
def joint := [("a","x"),("b","y")]
def getPairs (cs : List Word) := ((retained forms cs).toOption.getD [])
def difference {α} [BEq α] (x y : List α) := x.filter (!y.contains ·)
def dist (l r : List Word) := (difference (getPairs l) (getPairs r)).length + (difference (getPairs r) (getPairs l)).length
def count (cs : List Word) := (getPairs cs).length
def observation : Nat → Bool
 | 1 => (pairs forms).length == 6 && count fine == 6
 | 2 => (ws 3).length == 8 && (ws 3).eraseDups.length == 8
 | 3 => distinguishes (ws 3) obs && (pairs obs).all fun (a,b) => !distinguishes (ws 3) [a,b]
 | 4 => (descriptionLength ts grammar).toOption == some 4
 | 5 => minimal ["a","b","a"] prog == ["alternate"]
 | 6 => FiniteSources.refines fine middle && FiniteSources.refines middle coarse && FiniteSources.refines fine coarse
 | 7 => 2+3 == 5 && (ws 2).length*(ws 3).length == (ws 5).length && (ws 5).length == 32
 | 8 => ((retained joint (joint.map ([·]))).toOption.map List.length == some 1) && decide (1 ≤ 1+1)
 | 9 => count fine ≥ count middle && count middle ≥ count coarse && count coarse ≥ count one
 | 10 =>
   let c := (closed forms coarse).toOption.getD []
   (getPairs coarse).all (!c.contains ·) && count coarse+c.length == (pairs forms).length && (pairs forms).length == 6
 | 11 => (difference (getPairs fine) (getPairs coarse)).length == 2
 | 12 => dist coarse coarse == 0 && dist coarse middle == 1
 | 13 => dist fine coarse == dist coarse fine && dist fine coarse ≤ dist fine middle + dist middle coarse
 | 14 => (count coarse-count one)+(count fine-count coarse) == count fine-count one
 | 15 => ((wordSupport (["a","b","c","d","e","f","g","h"]) 1).toOption.map List.length == some (ws 3).length) &&
   (ws 3).length == 8 && ("base-eight",1) != ("two-label",3)
 | 16 => (List.range' 1 16).length == 16 && (pairs forms).length == 6 && (ws 3).length == 8
 | _ => false
end SFT.MathematicsTranslation.InformationMeasures
