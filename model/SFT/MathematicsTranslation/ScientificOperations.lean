import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.ComplexityOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ScientificOperations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations
abbrev Q := Rat
abbrev frac := ComplexityOperations.ratio
def enclosed (v l u : Q) := decide (l≤v ∧ v≤u)
def sep (x y : Q) := if x≥y then x-y else y-x
def nearest (v : Q) (d : Nat) := ((List.range' 1 (d*3)).map (fun k => frac k d)).foldl (fun (acc : Option Q) q =>
  match acc with
  | none => some q
  | some p => if sep q v<sep p v || (sep q v==sep p v && q<p) then some q else acc) none
def errorLedger (x y : Q) := [("exact",x),("represented",y),("separation",sep x y)]
def divide (a b : Q) := if b==0 then none else some (a/b)
def condition (a b x y : Q) := divide (sep x y) (sep a b)
def compose (x : Q) (steps : List ((Q → Q) × Q)) :=
  steps.foldl (fun (l,u) (f,e) => (f l-e,f u+e)) (x,x)
def convergence (es : List Q) := (es.zip es.tail).mapM fun (a,b) => divide a b
def mesh (l u : Q) (n : Nat) := if n==0 then none else some ((List.range (n+1)).map (fun i => l+frac i n*(u-l)))
def interp (a b : Q × Q) (x : Q) := do return a.2+(← divide ((x-a.1)*(b.2-a.2)) (b.1-a.1))
def trap (f : Q → Q) (xs : List Q) := ((xs.zip xs.tail).map fun (a,b) => (b-a)*(f a+f b)/2).sum
def rootInterval (target lo hi : Q) (steps : Nat) : Sum Q (Q × Q) × List (Q × Q × Q) := Id.run do
  let mut l:=lo; let mut u:=hi; let mut trace:=[]
  for _ in List.range steps do
    let m:=(l+u)/2
    trace:=trace++[(l,m,u)]
    if m*m==target then return (.inl m,trace)
    if m*m<target then l:=m else u:=m
  return (.inr (l,u),trace)
def solve (a b : Q × Q × Q) := do
  let (p,q,c):=a; let (r,s,d):=b; let det:=p*s-q*r
  return (← divide (c*s-q*d) det,← divide (p*d-c*r) det)
def modes (m : List (List Q)) := m.zipIdx.mapM (m:=Option) fun (row,i) => do
  return (← (row.drop i).head?,(List.range m.length).map fun j => if i==j then (1:Q) else 0)
def euler (v h : Q) (f : Q → Q) := v+h*f v
def smooth (xs : List Q) := (List.range' 1 (xs.length-2)).map (fun i => ((xs.drop (i-1)).head!+(xs.drop (i)).head!+(xs.drop (i+1)).head!)/3)
def average (xs : List Q) := divide xs.sum xs.length
def inverseFibres (ps : Word) (f : String → String) := ps.foldl (fun (m : List (String × Word)) p =>
  let k:=f p; (k,(m.lookup k).getD []++[p])::m.filter (·.1 != k)) []
def stats (xs : List Q) := do
  let vs:=FiniteSort.sort xs (fun a b => decide (a ≤ b))
  return (← average xs,← (vs.drop (vs.length/2)).head?,vs)
def sparse (es : List (Nat × Nat × Q)) (vs : List Q) (width : Nat) :=
  es.foldlM (m:=Option) (fun out (i,j,c) => do
    let old ← (out.drop i).head?
    let v ← (vs.drop j).head?
    return out.set i (old+c*v)) (List.replicate width (0:Q))
private def ratPower (x : Q) : Nat → Q
 | 0 => 1
 | n+1 => ratPower x n * x
def polynomial (cs : List (Nat × Q)) (v : Q) := (cs.map (fun (d,c) => c * ratPower v d)).sum
end SFT.MathematicsTranslation.ScientificOperations
