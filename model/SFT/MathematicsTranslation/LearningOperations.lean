import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.SecurityOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.LearningOperations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations
abbrev Row := String × Word × String
abbrev Hyp := Nat × String
def samples : List Row := [("e1",["held","open"],"left"),("e2",["open","held"],"right"),("e3",["held","held"],"left"),("e4",["open","open"],"right")]
def alternatives (ps : List Nat) := ps.flatMap fun p => ["left","right"].map (p,·)
def family := alternatives [0,1]
def best : Hyp := (0,"left")
def classify (h : Hyp) (fs : Word) := ((fs.drop (h.1)).head?).map fun f => if f=="held" then h.2 else SecurityOperations.flip h.2
def risk (h : Hyp) (rows : List Row) : Option Rat := do
  if rows.isEmpty then none else
    let errors ← rows.mapM fun (_,fs,t) => return (← classify h fs) != t
    return ComplexityOperations.ratio (errors.count true) rows.length
def split (rs : List Row) (a b c : Word) :=
  let groups := [a,b,c].map fun ids => rs.filter (fun r => ids.contains r.1)
  if (groups.map List.length).sum==rs.length && !a.any b.contains && !a.any c.contains && !b.any c.contains then some groups else none
def minimizers (hs : List Hyp) (rs : List Row) : Option (List Hyp × List (Rat × Hyp)) := do
  let scored : List (Rat × Hyp) ← hs.mapM fun h => return (← risk h rs,h)
  let low ← (scored.map Prod.fst).min?
  return ((scored.filter (·.1==low)).map Prod.snd,scored)
def realized (ps : Language) (hs : List Hyp) := do
  let vs ← hs.mapM fun h => ps.mapM (classify h)
  return vs.eraseDups
def shattered (ps : Language) (hs : List Hyp) := do
  let vs ← realized ps hs
  return (vs.length==(products ["left","right"] ps.length).length,vs)
def sufficient (rs : List Row) (indexes : List Nat) :=
  let coords:=fun (r : Row) => indexes.map (fun i => (r.2.1.drop i).head?)
  rs.all fun a => rs.all fun b => coords a != coords b || a.2.2==b.2.2
def partitions (items : Word) (assignments : Language) := assignments.map fun s =>
  ["a","b"].map fun k => ((items.zip s).filter (·.2==k)).map Prod.fst
def posterior (prior likelihood : List (String × Rat)) : Option (List (String × Rat)) := do
  let w : List (String × Rat) ← prior.mapM (m:=Option) fun (k,v) => return (k,v*(← likelihood.lookup k))
  let total := (w.map Prod.snd).sum
  if total==0 then none else some (w.map fun (k,v) => (k,v/total))
private def descend (transition measure : Nat → Nat) :
    (bound x : Nat) → measure x ≤ bound → Option (Nat × List Nat)
  | 0,x,h =>
    let y := transition x
    if y==x then some (x,[x]) else
    if lt : measure y < measure x then (Nat.not_lt_zero _ (Nat.lt_of_lt_of_le lt h)).elim else none
  | k+1,x,h =>
    let y := transition x
    if y==x then some (x,[x]) else
    if lt : measure y < measure x then do
      let (v,t) ← descend transition measure k y (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le lt h))
      return (v,x::t)
    else none
def descent (transition measure : Nat → Nat) (x : Nat) : Option (Nat × List Nat) :=
  descend transition measure (measure x) x (Nat.le_refl _)
def online (ps ts : Word) (c : String) :=
  (((ps.zip ts).filter fun (a,b) => a != b).length,(ts.filter (· != c)).length)
abbrev Item := Nat × Nat × String × Word
private def pathLE : Word → Word → Bool
  | [],_ => true
  | _::_,[] => false
  | x::xs,y::ys => if x==y then pathLE xs ys else SFT.Host.Text.le x y
def itemLE (a b : Item) :=
  if a.1 != b.1 then decide (a.1<b.1) else if a.2.1 != b.2.1 then decide (a.2.1<b.2.1) else
  if a.2.2.1 != b.2.2.1 then SFT.Host.Text.le a.2.2.1 b.2.2.1 else pathLE a.2.2.2 b.2.2.2
abbrev Frontier := List Item
def planStep (g : List (String × List (String × Nat))) (h : List (String × Nat)) (target : String) (q : Frontier) : Option (Sum (Nat × Word) Frontier) := do
  let sorted := FiniteSort.sort q itemLE
  let (_,cost,k,path)::rest := sorted | none
  if k==target then return .inl (cost,path)
  let add ← ((g.lookup k).getD []).mapM fun (n,w) => return (cost+w+(← h.lookup n),cost+w,n,path++[n])
  return .inr (rest++add)
def replayPlan (step : Frontier → Option (Sum (Nat × Word) Frontier)) : Nat → Frontier → Option (Nat × Word)
  | 0,_ => none
  | n+1,q => do
    match ← step q with
    | .inl result => return result
    | .inr rest => replayPlan step n rest
def policyTrace (state ruleName : String) (rule : String → String) :=
  let a:=rule state; (a,[("observe",state),("rule",ruleName),("act",a)])
def robust (model : (String × String) → String) (ns : List Edges) := ns.all fun n => (n.map model).eraseDups.length==1
end SFT.MathematicsTranslation.LearningOperations
