import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.AlgorithmOperations
open FormalComputation ComputabilityOperations
def linear (w : Word) (target : String) := Id.run do
  let mut trace : List (Nat × String) := []
  for (x,i) in w.zipIdx do
    trace := trace++[(i,x)]
    if x==target then return (some i,trace)
  return (none,trace)
def ordered (w : Word) (target : String) := Id.run do
  let mut lo := 0
  let mut hi := w.length
  let mut trace : List (Nat × Nat × Nat × String) := []
  for _ in List.range w.length do
    if lo≥hi then break
    let mid := (lo+hi)/2
    let x := w[mid]!
    trace := trace++[(lo,mid,hi,x)]
    if x==target then return (some mid,trace)
    if x<target then lo:=mid+1 else hi:=mid
  return (none,trace)
def insertion (xs : List Nat) := xs.foldl (fun (acc,trace) x =>
  let idx := (acc.takeWhile (·≤x)).length
  let next := acc.take idx ++ [x] ++ acc.drop idx
  (next,trace++[next])) (([],[]) : List Nat × List (List Nat))
def bucket (xs alphabet : Word) := alphabet.flatMap fun k => xs.filter (·==k)
def wordDivide (a b : Word) := if b.isEmpty then none else
  some (List.replicate (a.length/b.length) "part",a.drop ((a.length/b.length)*b.length))
def matchingOffsets (xs pat : Word) := (List.range (xs.length+1-pat.length)).filter (fun i => (xs.drop i).take pat.length==pat)
def edits (a b : Word) := Id.run do
  let mut rows := [List.range (b.length+1)]
  for (x,i) in a.zipIdx do
    let mut row := [i+1]
    let last := rows.getLast!
    for (y,j) in b.zipIdx do
      row := row++[min (min (last[j+1]!+1) (row.getLast!+1)) (last[j]! + (if x==y then 0 else 1))]
    rows := rows++[row]
  return (rows.getLast!.getLast!,rows)
abbrev Graph := List (String × Word)
def treeVisit (g : Graph) (root : String) := Id.run do
  let mut stack := [root]
  let mut order : Word := []
  -- A finite rooted tree visits at most one vertex per incoming edge plus its root.
  for _ in List.range (1+(g.map (·.2.length)).sum) do
    let n::ns := stack | break
    order := order++[n]
    stack := (g.lookup n).getD [] ++ ns
  return order
def breadth (g : Graph) (src : String) := Id.run do
  let mut seen := [src]
  let mut pend := [src]
  let mut order : Word := []
  let mut tree : Edges := []
  for _ in List.range (1+(g.map (·.2.length)).sum) do
    let n::ns := pend | break
    pend:=ns
    order:=order++[n]
    for t in (g.lookup n).getD [] do
      unless seen.contains t do
        seen:=seen++[t]
        tree:=tree++[(n,t)]
        pend:=pend++[t]
  return (order,tree,seen)
def shortest (g : List (String × List (String × Nat))) (src : String) := Id.run do
  let mut distances := [(src,0)]
  let mut paths := [(src,[src])]
  let mut pending := [src]
  -- Every strict improvement is witnessed by a simple path of nonnegative cost.
  let edges := (g.map (·.2.length)).sum
  for _ in List.range ((edges+1)^(edges+1)) do
    if pending.isEmpty then break
    let d := fun n => (distances.lookup n).getD 0
    let n := pending.foldl (fun a b => if d b < d a then b else a) pending.head!
    pending := pending.erase n
    for (k,c) in (g.lookup n).getD [] do
      let v := (distances.lookup n).getD 0+c
      if (distances.lookup k).all (v<·) then
        distances:=(k,v)::distances.filter (·.1 != k)
        paths:=(k,(paths.lookup n).getD []++[k])::paths.filter (·.1 != k)
        pending:=pending++[k]
  return (distances,paths)
def arrangements {α} : Nat → List α → List (List α)
  | 0,_ => [[]]
  | k+1,xs => xs.zipIdx.flatMap fun (x,i) => (arrangements k (xs.eraseIdx i)).map (x::·)
def matchings (l r : Word) (allowed : Edges) :=
  ((arrangements l.length r).map l.zip).filter (fun pairs => pairs.all allowed.contains)
def poly (a b : List (Nat × Int)) := Id.run do
  let mut out : List (Nat × Int) := []
  for (j,c) in a do
    for (k,d) in b do
      let n:=j+k
      out:=(n,(out.lookup n).getD 0+c*d)::out.filter (·.1 != n)
  return out
abbrev Pt := Nat × Nat
def orient (p q r : Pt) :=
  let f:=p.1*q.2+q.1*r.2+r.1*p.2; let s:=p.2*q.1+q.2*r.1+r.2*p.1
  if f>s then "left" else if s>f then "right" else "aligned"
def hull (ps : List Pt) := (arrangements 2 ps).filterMap fun pair => do
  let [p,q]:=pair | none
  let sides := (ps.filter (fun r => r != p && r != q)).map (orient p q)
  if sides.contains "left" && sides.contains "right" then none else some (p,q)
def tiling (n : Nat) :=
  let vals := (List.range (n-1)).foldl (fun (vs : List Nat) _ => vs ++ [vs.getLast!+vs.dropLast.getLast!]) [1,1]
  (vals[n]!,vals)
def greedy (ivs : List Pt) := Id.run do
  let mut chosen : List Pt := []
  for iv in ivs.mergeSort (fun a b => a.2≤b.2) do
    if chosen.getLast?.all (fun last => iv.1≥last.2) then chosen:=chosen++[iv]
  return chosen
def combinations {α} : Nat → List α → List (List α)
  | 0,_ => [[]]
  | _+1,[] => []
  | n+1,x::xs => (combinations n xs).map (x::·) ++ combinations (n+1) xs
def best (items : List Pt) (limit : Nat) :=
  let all := (List.range (items.length+1)).flatMap (fun n => combinations n items)
  let valid := (all.filter (fun row => (row.map Prod.fst).sum≤limit)).map (fun row => ((row.map Prod.snd).sum,row))
  (valid.foldl (fun a b => if b.1>a.1 then b else a) valid.head!,valid)
inductive Layer where
  | atom (n : Nat)
  | group (children : List Layer)
def groupPairs : List Layer → List Layer
  | [] => []
  | [x] => [.group [x]]
  | x::y::xs => .group [x,y] :: groupPairs xs
def layers (xs : List Layer) := Id.run do
  let mut rows := [xs]
  for _ in List.range xs.length do
    let r := rows.getLast!
    if r.length≤1 then break
    rows:=rows++[groupPairs r]
  return rows
def localRounds (g : Graph) (source : String) := Id.run do
  let mut known := [source]
  let mut rows := [known]
  for _ in List.range (1+(g.map (·.2.length)).sum) do
    let next := (known ++ known.flatMap (fun k => (g.lookup k).getD [])).eraseDups
    if next==known then break
    known:=next
    rows:=rows++[known]
  return rows
def stream (xs : Word) := xs.foldl (fun (s,t) x => let next := (s++[x]).eraseDups; (next,t++[next])) (([],[]) : Word × Language)
def ratIter (r : Rat) (steps : Nat) := steps.repeat (fun (v,t) => let n:Rat := (v+1)/2; (n,t++[n])) (r,[r])
inductive Expr where
  | atom (v : String)
  | node (op : String) (l r : Expr)
  deriving DecidableEq,Repr
def simplify : Expr → Expr
  | .atom v => .atom v
  | .node op l r => let a:=simplify l; let b:=simplify r; if op=="join" && a==b then a else .node op a b
end SFT.MathematicsTranslation.AlgorithmOperations
