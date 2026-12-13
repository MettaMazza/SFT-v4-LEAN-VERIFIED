import SFT.Host.CollectionOperations
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
open SFT.Host.CollectionOperations
namespace SFT.Materials.CompLedgerLaws
open MechanicalLedgerLaws (pos)
abbrev Names := List String
abbrev DataRow := String × Names × Names × String
def distinct (xs : Names) := xs.eraseDups.length == xs.length
def representation (xs : List DataRow) : Except String (List DataRow × Nat × Bool × Bool) := do
 if xs.isEmpty || !distinct (xs.map Prod.fst) || xs.any (fun (_,s,p,r) => s.isEmpty || p.isEmpty || r.isEmpty) then throw "material data invalid"
 pure (xs,xs.length,true,true)
def properties (s p : Names) (k m : String) : Except String (Names × Names × String × String × Bool) := do
 if s.isEmpty || p.isEmpty || k.isEmpty || m.isEmpty then throw "structure-property record invalid"
 pure (s,p,k,m,true)
def simulationRecords {α β : Type} [BEq α] [LawfulBEq α] (empty : α → Bool) (i : α) (xs : List α) (ts : List (List β)) (b : String) : Except String (α × List α × List (List β) × String × Nat × Bool) := do
 if empty i || xs.head? != some i || ts.length+1 != xs.length || ts.any (fun t => t.length != 2) || b.isEmpty then throw "finite simulation invalid"
 pure (i,xs,ts,b,ts.length,true)
def simulation (i : String) (xs : Names) (ts : List Names) (b : String) : Except String (String × Names × List Names × String × Nat × Bool) :=
 simulationRecords String.isEmpty i xs ts b
def characters (s : String) := (SFT.Host.Text.chars s).map (fun c => String.ofList [c])
def scalesRecords {α β γ : Type} (s : List α) (m : List β) (hs : List (List γ)) : Except String (List α × List β × List (List γ) × Bool) := do
 if s.length < 2 || m.length != s.length || hs.length+1 != s.length || hs.any (fun h => h.length != 2) then throw "multiscale composition invalid"
 pure (s,m,hs,true)
def scales (s m : Names) (hs : List Names) : Except String (Names × Names × List Names × Bool) :=
 scalesRecords s m hs
def errors (xs : List Rat) (t : Rat) (s : String) : Except String (List Rat × Rat × String × Bool) := do
 if xs.isEmpty || xs.any (fun x => decide (x ≤ 0)) || t ≤ 0 || xs.sum != t || s.isEmpty then throw "error ledger invalid"
 pure (xs,t,s,true)
def errorsWith {α β : Type} (part : α → Except String Rat) (total : β → Except String Rat)
    (xs : List α) (t : β) (scope : String) : Except String (List Rat × Rat × String × Bool) := do
 let parts ← xs.mapM part
 let value ← total t
 errors parts value scope

def inverseProblem (cs : Names) (rs : List (String × String)) (t : String) : Except String (Names × List (String × String) × String × Names × Bool) := do
 let ids := rs.map Prod.fst
 if cs.isEmpty || rs.length != cs.length ||
    !(ids.all cs.contains && cs.all ids.contains) || t.isEmpty then throw "inverse problem invalid"
 let hits := (rs.filter (fun r => r.2 == t)).map Prod.fst
 if hits.length != 1 then throw "inverse survivor not unique"
 pure (cs,rs,t,hits,true)
def learning {α β : Type} [BEq α] (train : List β) (testSet predictions : List α) (m : String) : Except String (List β × List α × List α × String × Nat × Nat × Bool) := do
 if train.isEmpty || testSet.length < 2 || predictions.length != testSet.length || m.isEmpty then throw "learning boundary invalid"
 let n := ((testSet.zip predictions).filter (fun x => x.1 == x.2)).length
 let k := testSet.length-n
 if n < 1 || k < 1 then throw "both outcome classes must be retained"
 pure (train,testSet,predictions,m,n,k,true)
abbrev Entry := String × String × String × String
def database (xs : List Entry) : Except String (List Entry × Nat × Bool) := do
 if xs.isEmpty || !distinct (xs.map Prod.fst) || xs.any (fun (_,p,s,v) => p.isEmpty || s.isEmpty || v.isEmpty) then throw "database invalid"
 pure (xs,xs.length,true)
def phaseFieldRecords {α β : Type} (n : Int) (ss : List α) (us : List (List β)) (b : String) : Except String (Nat × List α × List (List β) × String × Bool) := do
 let x ← pos n "cells"
 if ss.length != x || us.isEmpty || us.any (fun u => u.length != 2) || b.isEmpty then throw "phase field record invalid"
 pure (x,ss,us,b,true)
def phaseField (n : Int) (ss : Names) (us : List Names) (b : String) : Except String (Nat × Names × List Names × String × Bool) :=
 phaseFieldRecords n ss us b
def dynamicsRecords {α β γ : Type} [BEq α] [LawfulBEq α] (ps : List α) (ss : List β) (ts : List (List γ)) (b : String) : Except String (List α × List β × List (List γ) × String × Bool) := do
 if ps.isEmpty || ps.eraseDups.length != ps.length || ss.length < 2 || ts.length+1 != ss.length || b.isEmpty then throw "molecular dynamics record invalid"
 pure (ps,ss,ts,b,true)
def dynamics (ps ss : Names) (ts : List Names) (b : String) : Except String (Names × Names × List Names × String × Bool) :=
 dynamicsRecords ps ss ts b
def electronic (ss os : Names) (ns : List Int) (m : String) : Except String (Names × Names × List Nat × String × Nat × Bool) := do
 let xs ← ns.mapM (fun n => pos n "occupation")
 if ss.isEmpty || os.isEmpty || os.length != xs.length || m.isEmpty then throw "electronic structure record invalid"
 pure (ss,os,xs,m,xs.sum,true)
abbrev Observation (α : Type) := String × α × α × String × String × String
abbrev ValidationRow (ι α β υ χ σ : Type) := ι × α × β × υ × χ × σ

def validationRecords {ι α β υ χ σ : Type} [BEq ι] [LawfulBEq ι]
    (same : α → β → Bool) (noUnits : υ → Bool) (noUncertainty : χ → Bool)
    (noSource : σ → Bool) (rs : List (ValidationRow ι α β υ χ σ)) :
    Except String (List (ValidationRow ι α β υ χ σ) × Nat × Nat × Bool) := do
 if rs.length < 2 || (rs.map Prod.fst).eraseDups.length != rs.length ||
    rs.any (fun (_,_,_,u,q,s) => noUnits u || noUncertainty q || noSource s) then
   throw "validation ledger invalid"
 let n := (rs.filter (fun r => same r.2.1 r.2.2.1)).length
 let k := rs.length-n
 if n < 1 || k < 1 then throw "favourable and adverse rows required"
 pure (rs,n,k,true)

def validation {α : Type} [BEq α] (rs : List (Observation α)) : Except String (List (Observation α) × Nat × Nat × Bool) :=
 validationRecords (· == ·) String.isEmpty String.isEmpty String.isEmpty rs
end SFT.Materials.CompLedgerLaws
