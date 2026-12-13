import SFT.Host.RationalArithmetic
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.SoftLedgerLaws
open MechanicalLedgerLaws (pos ratio)
abbrev Names := List String
def parts (xs : List Nat) := xs.map (fun x => ratio x xs.sum)
def colloid (t f a : Int) (i c : String) : Except String (Nat × Nat × String × String × Rat × Bool) := do
 let n ← pos t "total"
 let x ← pos f "free"
 let y ← pos a "aggregated"
 if x+y != n || i.isEmpty || c.isEmpty then throw "colloid ledger invalid"
 pure (x,y,i,c,ratio y n,true)
def gelRecords {α : Type} (n l : Int) (path : List α) (r : String) : Except String (Nat × Nat × List α × String × Rat × Bool) := do
 let x ← pos n "nodes"
 let y ← pos l "links"
 if path.length < 2 || r.isEmpty then throw "gel network incomplete"
 pure (x,y,path,r,ratio y (x+y),true)
def gel (n l : Int) (path : Names) (r : String) : Except String (Nat × Nat × Names × String × Rat × Bool) :=
 gelRecords n l path r
def foam (i r d c : Int) (g : String) : Except String (Nat × Nat × Nat × Nat × String × Rat × Bool) := do
 let n ← pos i "initial"
 let x ← pos r "retained"
 let y ← pos d "drained"
 let z ← pos c "cells"
 if x+y != n || g.isEmpty then throw "foam ledger invalid"
 pure (n,x,y,z,g,ratio y n,true)
def liquidRecords {α β : Type} [BEq α] [LawfulBEq α] (ls : List α) (ns : List Int) (p : String) (ds : List β) : Except String (List α × List Nat × String × List β × List Rat × Bool) := do
 if ls.length < 2 || ls.length != ns.length || ls.eraseDups.length != ls.length || p.isEmpty then throw "orientation record incomplete"
 let xs ← ns.mapM (fun n => pos n "orientation")
 pure (ls,xs,p,ds,parts xs,true)
def liquid (ls : Names) (ns : List Int) (p : String) (ds : Names) : Except String (Names × List Nat × String × Names × List Rat × Bool) :=
 liquidRecords ls ns p ds
def emulsionRecords {α β : Type} (ns : List Int) (ls : List α) (i : String) (path : List β) : Except String (List Nat × List α × String × List β × List Rat × Bool) := do
 if ns.length < 2 || ns.length != ls.length || i.isEmpty || path.length < 2 then throw "emulsion record incomplete"
 let xs ← ns.mapM (fun n => pos n "droplet")
 pure (xs,ls,i,path,parts xs,true)
def emulsion (ns : List Int) (ls : Names) (i : String) (path : Names) : Except String (List Nat × Names × String × Names × List Rat × Bool) :=
 emulsionRecords ns ls i path
def membraneRecords {α : Type} (i t r : Int) (ls : List α) (label : String) : Except String (Nat × Nat × Nat × List α × String × Rat × Bool) := do
 let n ← pos i "incident"
 let x ← pos t "transported"
 let y ← pos r "retained"
 if x+y != n || ls.isEmpty || label.isEmpty then throw "membrane ledger invalid"
 pure (n,x,y,ls,label,ratio x n,true)
def membrane (i t r : Int) (ls : Names) (label : String) : Except String (Nat × Nat × Nat × Names × String × Rat × Bool) :=
 membraneRecords i t r ls label
def granular (g c : Int) (ns : List Int) (p : String) : Except String (Nat × Nat × List Nat × String × List Rat × Bool) := do
 let x ← pos g "grains"
 let y ← pos c "contacts"
 let xs ← ns.mapM (fun n => pos n "load")
 if xs.isEmpty || p.isEmpty then throw "granular record incomplete"
 pure (x,y,xs,p,parts xs,true)
def jamRecords {α : Type} (a b : String) (i r : Int) (path : List α) : Except String (String × String × Nat × Nat × List α × Rat × Bool) := do
 let x ← pos i "applied"
 let y ← pos r "resisted"
 if a == b || a.isEmpty || b.isEmpty || y > x || path.length < 2 then throw "jamming boundary incomplete"
 pure (a,b,x,y,path,ratio y x,true)
def jam (a b : String) (i r : Int) (path : Names) : Except String (String × String × Nat × Nat × Names × Rat × Bool) :=
 jamRecords a b i r path
def responsiveRecords {α β : Type} [BEq β] [LawfulBEq β] (s : String) (a b : β) (i r : Int) (path : List α) : Except String (String × β × β × Nat × Nat × List α × Rat × Bool) := do
 let x ← pos i "input"
 let y ← pos r "response"
 if a == b || s.isEmpty || path.length < 3 then throw "responsive path incomplete"
 pure (s,a,b,x,y,path,ratio y x,true)
def responsive (s a b : String) (i r : Int) (path : Names) : Except String (String × String × String × Nat × Nat × Names × Rat × Bool) :=
 responsiveRecords s a b i r path
def activeRecords {α : Type} (i m d a : Int) (path : List α) : Except String (Nat × Nat × Nat × Nat × List α × Rat × Bool) := do
 let n ← pos i "input"
 let x ← pos m "motion"
 let y ← pos d "dissipated"
 let z ← pos a "agents"
 if x+y != n || path.length < 3 then throw "active ledger invalid"
 pure (n,x,y,z,path,ratio x n,true)
def active (i m d a : Int) (path : Names) : Except String (Nat × Nat × Nat × Nat × Names × Rat × Bool) :=
 activeRecords i m d a path
end SFT.Materials.SoftLedgerLaws
