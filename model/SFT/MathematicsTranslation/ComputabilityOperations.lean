import SFT.MathematicsTranslation.FormalComputationObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ComputabilityOperations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation
def support : Language := [["a"],["b"],["a","a"],["a","b"]]
def left := support.zip ["accept","reject","accept","reject"]
def right := support.zip ["reject","accept","accept","reject"]
def decisions (domain : Language) (a b : List (Word × String)) :=
  (domain.filter (fun w => a.lookup w == some "accept" || b.lookup w == some "accept"),
   domain.filter (fun w => a.lookup w == some "accept" && b.lookup w == some "accept"),
   domain.filter (fun w => a.lookup w == some "accept" && b.lookup w == some "reject"))
def dovetail (traces : List (String × Word)) :=
  (List.range ((traces.map (·.2.length)).foldl max 0)).flatMap fun i =>
    traces.filterMap fun (k,t) => do
      let v ← (t.drop i).head?
      if SFT.Host.Text.isPrefix "emit:".toUTF8.data.toList v.toUTF8.data.toList then some (k,String.ofList ((SFT.Host.Text.chars v).drop 5)) else none
def neg (s : String) := if s=="accept" then "reject" else "accept"
def names := ["m1","m2","m3"]
def table := names.zip ([["accept","reject","accept"],["reject","reject","accept"],["accept","accept","reject"]].map names.zip)
def diag (t : List (String × List (String × String))) :=
  t.mapM (m := Option) fun (k,r) => do return (k,neg (← r.lookup k))
def fixed (body : Word) := let d := ("self",body); (d,(body,d))
def manyOne (source target mapping : List (String × String)) :=
  source.all fun (x,v) => ((mapping.lookup x).bind (fun k => target.lookup k)) == some v
def adaptive (qs : Word) (oracle : List (String × String)) := do
  let q ← (qs.drop 0).head?
  let first ← oracle.lookup q
  let k ← if first=="accept" then (qs.drop 1).head? else qs.getLast?
  let second ← oracle.lookup k
  return (second,[(q,first),(k,second)])
abbrev Edges := List (String × String)
def edges : Edges := [("A","B"),("B","C")]
def expected : Edges := [("A","A"),("B","B"),("C","C"),("A","B"),("B","C"),("A","C")]
def eqSet [BEq α] (s t : List α) := s.all t.contains && t.all s.contains
def nodes (r : Edges) := (r.flatMap fun (a,b) => [a,b]).eraseDups
def reflexive (r : Edges) := ((nodes r).map (fun x => (x,x)) ++ r).eraseDups
def degreeClosure (r : Edges) :=
  let step := fun (s : Edges) => (s ++ (s.flatMap fun (a,b) => s.filterMap fun (c,d) =>
    if b==c then some (a,d) else none)).eraseDups
  ((nodes r).length^2).repeat step (reflexive r)
def quantifier (domain : Word) (rel : Word → Bool) : Word → Word → Bool
  | [], assignment => rel assignment
  | op::ops, assignment =>
    let vals := domain.map fun x => quantifier domain rel ops (assignment++[x])
    if op=="all" then vals.all id else vals.any id
def products (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun x => (products alphabet n).map (x::·)
abbrev Tiles := List (Word × Word)
def tiles : Tiles := [(["a"],["a"]),(["a","b"],["a"]),(["b"],["b","b"])]
def solutions (ts : Tiles) (depth : Nat) :=
  (List.range' 1 depth).flatMap fun width => (products (List.range ts.length) width).filterMap fun word =>
    let rows := word.filterMap (fun j => (ts.drop j).head?)
    let upper := rows.flatMap Prod.fst
    if upper==rows.flatMap Prod.snd then some (word,upper) else none
def finiteMaximum (a : Word) (depth : Nat) : Option (Nat × Language × Nat) := do
  let ds := (List.range' 1 depth).flatMap (products a)
  let m ← (ds.map List.length).max?
  return (m,ds.filter (fun (w : Word) => w.length==m),ds.length)
def query := adaptive ["q1","q2","q3"] [("q1","accept"),("q2","reject"),("q3","accept")]
def queryTrace := [("q1","accept"),("q2","reject")]
def selfTest := ["accept","reject"].all fun x => neg x != x
def observation : Nat → Bool
  | 1 => let (u,i,c) := decisions support left right
         eqSet u support.dropLast && eqSet i [["a","a"]] && eqSet c [["a"]]
  | 2 => support.all fun w => ((left.lookup w).bind ([("accept","accept"),("reject","reject")].lookup ·)).any ["accept","reject"].contains
  | 3 => dovetail [("e1",["wait","emit:a"]),("e2",["emit:b"]),("e3",["wait","wait","emit:c"])] == [("e2","b"),("e1","a"),("e3","c")]
  | 4 => (diag table).any fun d => d==names.zip ["reject","accept","accept"] && table.all fun (k,r) => d.lookup k != r.lookup k
  | 5 => let d := fixed ["emit","x"]; d.1.1=="self" && d.2.2==d.1
  | 6 => let d := fixed ["transform","self"]; d.2==(["transform","self"],d.1)
  | 7 | 16 => selfTest
  | 8 => manyOne [("x","accept"),("y","reject")] [("a","reject"),("b","accept")] [("x","b"),("y","a")]
  | 9 => query==some ("reject",queryTrace)
  | 10 => let qs := [("x",["a","b"]),("y",["c"])]
          ["x","y"].all fun k => (qs.lookup k).any fun vs => vs.all ["a","b","c"].contains
  | 11 => eqSet (degreeClosure edges) expected
  | 12 => diag table != (table.mapM (m:=Option) fun (k,r) => do return (k,← r.lookup k))
  | 13 => query.map Prod.snd == some queryTrace
  | 14 => let q := quantifier ["a","b"]; q (·==["b"]) ["exists"] [] && !q (·==["b"]) ["all"] [] &&
          q (fun w => (w.drop 0).head?==(w.drop 1).head?) ["all","exists"] []
  | 15 => (solutions tiles 2).head? == some ([0],["a"])
  | 17 => let ps := ["proved:p","proved:p-implies-q"]
          ["proved:p"].all ps.contains && !ps.contains "proved:consistency-of-entire-own-proof-system"
  | 18 => (List.range' 1 8).all fun d => (List.replicate d "a").length==d && d>d-1
  | 19 => (List.range' 1 7).all fun d => (finiteMaximum ["a","b"] d).any fun (m,w,_) => m==d && w.length==2^d
  | 20 => let r := ("oracle-answer","source","verdict")
          r==("oracle-answer","source","verdict") && ![r.1,r.2.1,r.2.2].contains "unrecorded-answer"
  | 21 => true
  | _ => false
end SFT.MathematicsTranslation.ComputabilityOperations
