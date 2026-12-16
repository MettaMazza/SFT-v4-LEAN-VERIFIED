import SFT.MathematicsTranslation.FormalKernel
import SFT.MathematicsTranslation.RepresentationObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.FormalComputation
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
abbrev Word := List String
abbrev Language := List Word
def alphabet := ["a","b"]
def config (s : String) (w : Word) (head : Nat) : Except String (String × Word × Nat) :=
 if w.isEmpty || head≥w.length then .error "configuration requires a nonempty generated tape and retained head" else .ok (s,w,head)
def run (s : String) (r : List (String × Word)) (terminal : Word) (bound : Nat) : Word × String :=
 let rec loop (trace seen : Word) (x : String) : Nat → Word × String
  | 0 => (trace,"open-boundary")
  | n+1 => if terminal.contains x then (trace,"terminal") else
    match (r.lookup x).getD [] with
    | [] => (trace,"partial")
    | [y] => if seen.contains y then (trace++[y],"recurrent") else loop (trace++[y]) (y::seen) y n
    | _ => (trace,"branching")
 loop [s] [s] s bound
def union (a b : Language) := (a++b).eraseDups
def equalSet (a b : Language) := a.all b.contains && b.all a.contains
def concat (a b : Language) := (a.flatMap fun x => b.map (x++·)).eraseDups
def iteration (a : Language) : Nat → List Language
 | 0 => [[[]]]
 | n+1 => let levels := iteration a n; levels++[concat levels.getLast! a]
def parses (w : Word) := Id.run do
 -- Each cell is the complete split sum for that half-open substring.
 let mut sizes : List (Nat × Nat × Nat) := []
 for width in List.range' 1 w.length do
  for start in List.range (w.length-width+1) do
   let cell := fun a b => ((sizes.find? fun t => t.1==a && t.2.1==b).map (fun t => t.2.2)).getD 0
   let result := if width==1 && (w.drop start).head?==some "a" then 1 else
    ((List.range' 1 (width-1)).map fun cut => cell start cut * cell (start+cut) (width-cut)).sum
   sizes := (start,width,result)::sizes
 return ((sizes.find? fun t => t.1==0 && t.2.1==w.length).map (fun t => t.2.2)).getD 0
def generated : Nat → Language
 | 0 => [["a"]]
 | n+1 => let prev := generated n; union prev (concat prev prev)
def transitions := [(("q-even","a"),"q-odd"),(("q-even","b"),"q-even"),(("q-odd","a"),"q-even"),(("q-odd","b"),"q-odd")]
def accepts (w : Word) (initial : String) (finals : Word) (r : List ((String × String) × String)) :=
 ((w.foldlM (fun x a => r.lookup (x,a)) initial).any finals.contains)
def transduce (w : Word) (initial : String) (r : List ((String × String) × (String × Word))) :=
 w.foldlM (fun (acc : String × Word) a => do
  let (x,ys) ← r.lookup (acc.1,a)
  return (x,acc.2++ys)) (initial,[])
def rewriteAll (w : Word) (rules : List (Word × Word)) :=
 (rules.flatMap fun (a,b) => ((List.range (if a.length>w.length then 0 else w.length-a.length+1)).filterMap fun i =>
  if (w.drop i).take a.length==a then some (w.take i ++ b ++ w.drop (i+a.length)) else none)).eraseDups
def search (rules : List (Word × Word)) : Nat → Language → Language → Language → Option (Language × Language)
 | _,[],seen,ends => some (ends,seen)
 | 0,_::_,_,_ => none
 | fuel+1,w::pending,seen,ends =>
  if seen.contains w then search rules fuel pending seen ends else
  let next := rewriteAll w rules
  search rules fuel (next++pending) (w::seen) (if next.isEmpty then w::ends else ends)
def normal (w : Word) (rules : List (Word × Word)) :=
 let alphabetSize := (w ++ rules.flatMap (fun p => p.1++p.2)).eraseDups.length
 let possible := ((List.range (w.length+1)).map (alphabetSize^·)).sum
 search rules (1+possible*rules.length*(w.length+1)) [w] [] []
def ends (w : Word) (rules : List (Word × Word)) (expected : Language) :=
 (normal w rules).any fun r => equalSet r.1 expected
def iterate (f : Word → Word) (v controls : Word) := controls.foldl (fun a _ => f a) v
def leastWitness (w : Word) (p : String → Bool) :=
 ((w.zipIdx.find? fun r => p r.1).map fun (x,i) => (w.take (i+1),some x)).getD (w,none)
def stackReverse (w : Word) := Id.run do
 let mut stack : Word := []
 let mut trace : List (String × String × Word) := []
 for x in w do
  stack := stack++[x]
  trace := trace++[("push",x,stack)]
 let mut output : Word := []
 for _ in w do
  let x := stack.getLast!
  stack := stack.dropLast
  output := output++[x]
  trace := trace++[("pop",x,stack)]
 return (output,trace)
def even (w : Word) := accepts w "q-even" ["q-even"] transitions
def observation : Nat → Bool
 | 1 => (config "q" ["a","b","a"] 1).toOption==some ("q",["a","b","a"],1)
 | 2 => (run "s" [("s",["t"])] ["t"] 3).2=="terminal" && (run "s" [] ["t"] 3).2=="partial"
 | 3 => (run "a" [("a",["accept"])] ["accept","reject"] 4).2=="terminal" && (run "r" [("r",["r2"]),("r2",["r"])] ["accept","reject"] 4).2=="recurrent"
 | 4 => let a : Language := [["a"],["b"]]; let b : Language := [["b"]]
        equalSet (union [["a"]] b) a && equalSet (a.filter b.contains) b && equalSet (a.filter (fun x => !b.contains x)) [["a"]]
 | 5 => equalSet (concat [["a"]] [["b"],["a"]]) [["a","b"],["a","a"]] && equalSet ((iteration [["a"],["b"]] 2).drop 2 |>.head!) (Representation.words alphabet 2)
 | 6 => parses ["a","a","a"]==2
 | 7 => (generated 2).all (fun w => parses w≥1) && !even ["a"]
 | 8 => (List.range 4).all fun n => (Representation.words alphabet n).all fun w => even w==(w.count "a"%2==0)
 | 9 => transduce ["a","b","a"] "q" [(("q","a"),("q",["x"])),(("q","b"),("q",["y"]))]==some ("q",["x","y","x"])
 | 10 => (stackReverse ["a","b","c"]).1==["c","b","a"] && ["a","b"].drop 1==["b"] && iterate (·++["x"]) [] ["c","c"]==["x","x"]
 | 11 => ends ["a","b","a","b"] [(["a","b"],["b","a"])] [["b","b","a","a"]]
 | 12 => ends ["a","a","a"] [(["a","a"],["a"])] [["a"]]
 | 13 => iterate (·++["x"]) [] ["a","b","c"]==["x","x","x"]
 | 14 => iterate (·++["x"]) ["s"] ["a","b"]==["s","x","x"] && leastWitness ["a","a","b","a"] (·=="b")==(["a","a","b"],some "b")
 | _ => false
end SFT.MathematicsTranslation.FormalComputation
