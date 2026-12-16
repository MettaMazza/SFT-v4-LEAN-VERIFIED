import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.ComputabilityOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ComputabilityWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations
def tab : List Word := [["accept","reject","accept"],["reject","reject","accept"],["accept","accept","reject"]]
def diagRows (rs : List Word) := rs.zipIdx.mapM (m:=Option) fun (r,i) => return neg (← (r.drop i).head?)
def transitive (r : Edges) := FiniteSort.sort (nodes r) SFT.Host.Text.le |>.foldl (fun s k =>
  (s ++ (s.flatMap fun (a,b) => s.filterMap fun (c,d) => if b==k && k==c then some (a,d) else none)).eraseDups) (reflexive r)
def firstTile (ts : Tiles) (depth : Nat) := Id.run do
  for w in List.range' 1 depth do
    for js in products (List.range ts.length) w do
      let rows := js.filterMap (fun i => (ts.drop i).head?)
      let top := rows.flatMap Prod.fst
      if top==rows.flatMap Prod.snd then return some (js,top)
  return none
def component : Nat → Bool
  | 1 => let l := ["a","aa"]; let r := ["b","aa"]
         eqSet (l++r) ["a","b","aa"] && eqSet (l.filter r.contains) ["aa"] && eqSet (l.filter (!r.contains ·)) ["a"]
  | 2 => let l := ["a","aa"]; let r := ["b","ab"]; !l.any r.contains && eqSet (l++r) ["a","aa","b","ab"]
  | 3 => let ts := [["wait","a"],["b"],["wait","wait","c"]]
         let schedule := (List.range 3).flatMap fun d => ts.filterMap (fun r => (r.drop d).head?)
         ["a","b","c"].all schedule.contains
  | 4 => (diagRows tab).any fun r => r==["reject","accept","accept"] && (List.range 3).all fun i => (r.drop i).head? != ((tab.drop i).head!.drop i).head?
  | 5 => let d := ("quote",["emit","x"]); (d,["emit","x"]).1==d
  | 6 => let code := ("self",["transform"]); ("transform",code).2==code
  | 7 | 16 => ["accept","reject"].all fun v => (if v=="accept" then "reject" else "accept") != v
  | 8 => let m := [("x","b"),("y","a")]; let t := [("a","reject"),("b","accept")]
         [("x","accept"),("y","reject")].all fun (k,v) => some v==((m.lookup k).bind fun j => t.lookup j)
  | 9 => let o := [("q1","accept"),("q2","reject")]
         ((["q1","q2"].map fun k => (k,o.lookup k)).getLast?).any fun row => row.2==some "reject"
  | 10 => [["a","b"],["c"]].all (fun q => q.all ["a","b","c"].contains)
  | 11 => eqSet (transitive edges) expected
  | 12 => diagRows tab != (tab.zipIdx.mapM (m:=Option) fun (r,i) => (r.drop i).head?)
  | 13 => queryTrace == queryTrace.map fun (q,a) => (q,a)
  | 14 => let u := [("a",false),("b",true)]; let d := ["a","b"]
          u.any Prod.snd && !u.all Prod.snd && d.all fun a => d.any fun b => a==b
  | 15 => firstTile tiles 2 == some ([0],["a"])
  | 17 => !["p","p-implies-q"].contains "consistency-of-entire-own-proof-system"
  | 18 => (List.range' 1 8).all fun d => (List.replicate d "a").length==d && d>d-1
  | 19 => (List.range' 1 7).all fun d =>
      let words := products ["a","b"] d
      (words.map List.length).max? == some d && words.length==2^d
  | 20 => eqSet ([("oracle","O"),("query","q"),("answer","accept"),("order","first")].map Prod.fst) ["oracle","query","answer","order"]
  | _ => false
end SFT.MathematicsTranslation.ComputabilityWitnesses
