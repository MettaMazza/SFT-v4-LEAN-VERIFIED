import SFT.Host.RationalArithmetic
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.SurfLedgerLaws
open MechanicalLedgerLaws (pos ratio)
abbrev Names := List String
def freeState (b s : Int) (ls : Names) (c : String) : Except String (Nat × Nat × Names × String × Rat × Bool) := do
 let x ← pos b "bulk sites"
 let y ← pos s "surface sites"
 if ls.isEmpty || ls.any String.isEmpty || c.isEmpty then throw "surface free-state record incomplete"
 pure (x,y,ls,c,ratio y (x+y),true)
def wettingWith {α : Type} (convert : α → Except String Rat) (c n : Int) (raw : α) (l s m : String) : Except String (Nat × Nat × Rat × String × String × String × Rat × Bool) := do
 let x ← pos c "contact sites"
 let y ← pos n "noncontact sites"
 let a ← convert raw
 if a ≤ 0 || [l,s,m].any String.isEmpty then throw "wetting record incomplete"
 pure (x,y,a,l,s,m,ratio x (x+y),true)
def wetting (c n : Int) (a : Rat) (l s m : String) : Except String (Nat × Nat × Rat × String × String × String × Rat × Bool) :=
 wettingWith (fun q => .ok q) c n a l s m
def adhesionRecords {α : Type} (i r s w : Int) (label : String) (path : List α) : Except String (Nat × Nat × Nat × Nat × String × List α × Rat × Bool) := do
 let n ← pos i "initial links"
 let x ← pos r "retained links"
 let y ← pos s "separated links"
 let z ← pos w "work quanta"
 if x+y != n || label.isEmpty || path.length < 2 then throw "adhesion ledger incomplete"
 pure (n,x,y,z,label,path,ratio z y,true)
def adhesion (i r s w : Int) (label : String) (path : Names) : Except String (Nat × Nat × Nat × Nat × String × Names × Rat × Bool) :=
 adhesionRecords i r s w label path
def coatingRecords {α : Type} (s : String) (ls iset : Names) (path : List α) : Except String (String × Names × Names × List α × Bool) := do
 if s.isEmpty || ls.isEmpty || iset.length != ls.length || (ls++iset).any String.isEmpty || path.length < 2 then throw "coating stack incomplete"
 pure (s,ls,iset,path,true)
def coating (s : String) (ls iset path : Names) : Except String (String × Names × Names × Names × Bool) :=
 coatingRecords s ls iset path
def roughness (hs : List Int) (s : Int) (m : String) : Except String (List Nat × Nat × String × Nat × Bool) := do
 let xs ← hs.mapM (fun h => pos h "profile height")
 let k ← pos s "lateral scale"
 let a := xs.max?.getD 0
 let b := xs.min?.getD 0
 if xs.length < 2 || a == b || m.isEmpty then throw "roughness profile incomplete"
 pure (xs,k,m,a-b,true)
def reactionRecords {α : Type} (s : Int) (rs ps : Names) (a b : String) (path : List α) : Except String (Nat × Names × Names × String × String × List α × Bool × Bool) := do
 let n ← pos s "surface sites"
 if rs.isEmpty || ps.isEmpty || (rs++ps).any String.isEmpty || a.isEmpty || a != b || path.length < 3 then throw "surface reaction handoff incomplete"
 pure (n,rs,ps,a,b,path,true,true)
def reaction (s : Int) (rs ps : Names) (a b : String) (path : Names) : Except String (Nat × Names × Names × String × String × Names × Bool × Bool) :=
 reactionRecords s rs ps a b path
def filmRecords {α : Type} (i c u : Int) (f s : String) (path : List α) : Except String (Nat × Nat × Nat × String × String × List α × Rat × Bool) := do
 let n ← pos i "initial sites"
 let x ← pos c "covered sites"
 let y ← pos u "uncovered sites"
 if x+y != n || f.isEmpty || s.isEmpty || path.length < 2 then throw "tribofilm ledger incomplete"
 pure (n,x,y,f,s,path,ratio x n,true)
def film (i c u : Int) (f s : String) (path : Names) : Except String (Nat × Nat × Nat × String × String × Names × Rat × Bool) :=
 filmRecords i c u f s path
def delaminationRecords {α : Type} (i a b : Int) (path : List α) (l s : String) : Except String (Nat × Nat × Nat × List α × String × String × Rat × Bool) := do
 let n ← pos i "interface links"
 let x ← pos a "intact links"
 let y ← pos b "separated links"
 if x+y != n || path.length < 2 || l.isEmpty || s.isEmpty then throw "delamination ledger incomplete"
 pure (n,x,y,path,l,s,ratio y n,true)
def delamination (i a b : Int) (path : Names) (l s : String) : Except String (Nat × Nat × Nat × Names × String × String × Rat × Bool) :=
 delaminationRecords i a b path l s
end SFT.Materials.SurfLedgerLaws
