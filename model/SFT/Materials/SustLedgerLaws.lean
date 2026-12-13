import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.SustLedgerLaws
open MechanicalLedgerLaws (pos ratio)
abbrev Names := List String
abbrev Amount := String × String × Rat × String
def embodied (xs : List Amount) (s : String) : Except String (List Amount × String × Rat × Bool) := do
 if xs.isEmpty || (xs.map Prod.fst).eraseDups.length != xs.length || xs.any (fun (_,k,a,r) => a ≤ 0 || k.isEmpty || r.isEmpty) || s.isEmpty then throw "embodied ledger invalid"
 pure (xs,s,(xs.map (·.2.2.1)).sum,true)
def embodiedWith {α : Type} (convert : α → Except String Rat)
    (xs : List (String × String × α × String)) (scope : String) :
    Except String (List Amount × String × Rat × Bool) := do
 let rows ← xs.mapM fun (i,k,a,r) => do pure (i,k,← convert a,r)
 embodied rows scope

def supplyRelation (available required : Nat) : String :=
 if available ≥ required then "sufficient" else "shortfall"

def availability (m : String) (a r : Int) (p s : String) : Except String (String × Nat × Nat × String × String × String × Bool) := do
 let x ← pos a "available"
 let y ← pos r "required"
 if [m,p,s].any String.isEmpty then throw "availability invalid"
 let rel := supplyRelation x y
 pure (m,x,y,p,s,rel,true)
def reuseRecords {α β γ : Type} (i : String) (s : List α) (o : List β) (k : List γ) : Except String (String × List α × List β × List γ × Bool) := do
 if i.isEmpty || s.length < 2 || o.length+1 != s.length || k.length != s.length then throw "reuse path invalid"
 pure (i,s,o,k,true)
def reuse (i : String) (s o k : Names) : Except String (String × Names × Names × Names × Bool) :=
 reuseRecords i s o k
def recovery (f r h : Int) (m s : String) : Except String (Nat × Nat × Nat × Rat × String × String × Bool) := do
 let n ← pos f "feed"
 let x ← pos r "recovered"
 let y ← pos h "residual"
 if x+y != n || m.isEmpty || s.isEmpty then throw "recovery ledger invalid"
 pure (n,x,y,ratio x n,m,s,true)
abbrev Transfer (α : Type) := String × String × α × String
def circular (ns : Names) (xs : List (Transfer Int)) (b : String) : Except String (Names × List (Transfer Nat) × String × Bool) := do
 let ys ← xs.mapM fun (u,v,n,i) => do pure (u,v,← pos n "flow",i)
 if ns.length < 2 || ns.eraseDups.length != ns.length || ys.isEmpty || ys.any (fun (u,v,_,i) => !ns.contains u || !ns.contains v || u == v || i.isEmpty) || b.isEmpty then throw "circular flow invalid"
 pure (ns,ys,b,true)
def durabilityRecords {α β : Type} (i : String) (a b : Int) (p : List α) (e : List β) : Except String (String × Nat × Nat × List α × List β × Nat × Bool) := do
 let x ← pos a "baseline"
 let y ← pos b "extended"
 if y ≤ x || i.isEmpty || p.isEmpty || e.isEmpty then throw "durability extension invalid"
 pure (i,x,y,p,e,y-x,true)
def durability (i : String) (a b : Int) (p e : Names) : Except String (String × Nat × Nat × Names × Names × Nat × Bool) :=
 durabilityRecords i a b p e
def handoffRecords {α β : Type} (m : String) (e : List α) (o : List β) (s h : String) : Except String (String × List α × List β × String × String × Bool) := do
 if m.isEmpty || e.isEmpty || e.length != o.length || s.isEmpty || h.isEmpty then throw "toxicity handoff invalid"
 pure (m,e,o,s,h,true)
def handoff (m : String) (e o : Names) (s h : String) : Except String (String × Names × Names × String × String × Bool) :=
 handoffRecords m e o s h
def sameFunctions {α : Type} [BEq α] [LawfulBEq α] (xs ys : List α) : Bool :=
 xs.all ys.contains && ys.all xs.contains

def substitutionRecords {α : Type} [BEq α] [LawfulBEq α]
    (a b : String) (r x y : List α) (c : String) :
    Except String (String × String × List α × String × Bool) := do
 if a.isEmpty || b.isEmpty || a == b || r.isEmpty || !sameFunctions x r ||
    !sameFunctions y r || c.isEmpty then throw "substitution invalid"
 pure (a,b,r,c,true)

def substitution (a b : String) (r x y : Names) (c : String) :
    Except String (String × String × Names × String × Bool) :=
 substitutionRecords a b r x y c
abbrev Fate := String × String × String × String × String
def terminal (rs : List Fate) (b : String) : Except String (List Fate × String × Bool) := do
 if rs.isEmpty || (rs.map Prod.fst).eraseDups.length != rs.length || rs.any (fun (_,m,f,r,s) => [m,f,r,s].any String.isEmpty) || b.isEmpty then throw "end-of-life custody invalid"
 pure (rs,b,true)
end SFT.Materials.SustLedgerLaws
