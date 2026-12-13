import SFT.Materials.MechanicalLedgerLaws
namespace SFT.Materials.ClassLedgerLaws
open MechanicalLedgerLaws (pos ratio)
abbrev Names := List String
def distinct (xs : Names) := xs.eraseDups.length == xs.length
def parts (xs : List Nat) := xs.map (fun x => ratio x xs.sum)
def alloy (cs : Names) (ns : List Int) (ps : Names) : Except String (Names × List Nat × Names × List Rat × Bool) := do
 if cs.length < 2 || !distinct cs || ns.length != ps.length || ns.isEmpty || ps.any String.isEmpty then throw "alloy identity incomplete"
 let xs ← ns.mapM (fun n => pos n "phase count")
 pure (cs,xs,ps,parts xs,SFT.Host.NatFraction.sum (parts xs) == SFT.Host.NatFraction.ofInt 1)
def ordered (ss : Names) (ns : List Int) (c : String) : Except String (Names × List Nat × String × List Rat × Bool) := do
 if ss.length < 2 || ss.length != ns.length || !distinct ss || c.isEmpty then throw "ordered-site record incomplete"
 let xs ← ns.mapM (fun n => pos n "occupancy")
 pure (ss,xs,c,parts xs,true)
def complexAlloy (ns : List Int) (cs ps : Names) : Except String (List Nat × Names × Names × List Rat × Bool) := do
 if ns.length < 3 || ns.length != cs.length || !distinct cs || ps.isEmpty then throw "compositionally complex record incomplete"
 let xs ← ns.mapM (fun n => pos n "component count")
 pure (xs,cs,ps,parts xs,true)
def refractory (s r : Int) (ps : Names) (label : String) : Except String (Nat × Nat × Names × String × Rat × Bool) := do
 let a ← pos s "service steps"
 let b ← pos r "survived steps"
 if b > a || ps.isEmpty || label.isEmpty then throw "high-temperature survival record incomplete"
 pure (a,b,ps,label,ratio b a,true)
def cement (b a p h : Int) (label : String) : Except String (Nat × Nat × Nat × Nat × String × List Rat × Bool) := do
 let x ← pos b "binder"
 let y ← pos a "aggregate"
 let z ← pos p "pore"
 let w ← pos h "hydration"
 if label.isEmpty then throw "cementitious specimen required"
 pure (x,y,z,w,label,parts [x,y,z,w],true)
def transfer (kind : String) (a r m i : Int) (label : String) : Except String (Nat × Nat × Nat × Nat × String × Rat × Bool) := do
 let n ← pos a "applied"
 let x ← pos r kind
 let y ← pos m "matrix"
 let z ← pos i "interface"
 if x+y+z != n || label.isEmpty then throw (SFT.Host.Utf8Append.append kind " transfer ledger invalid")
 pure (n,x,y,z,label,ratio x n,true)
def fibre := transfer "fibre"
def particle := transfer "particle"
def glass (orders : Names) (p m c : String) : Except String (Names × String × String × String × Bool × Bool) := do
 if orders.isEmpty || !["absent","held"].contains p || m.isEmpty || c.isEmpty then throw "metallic-glass record incomplete"
 pure (orders,p,m,c,p == "absent",true)
def ceramic (s f : Names) (c p : String) : Except String (Names × Names × String × String × Bool) := do
 if s.isEmpty || f.isEmpty || c.isEmpty || p.isEmpty then throw "ceramic subclass record incomplete"
 pure (s,f,c,p,!s.any f.contains)
def polymers (a b c : Names) : Except String (Names × Names × Names × Bool) := do
 let rows := [a,b,c]
 if rows.any (fun r => r.length != 3) then throw "polymer response triples required"
 if rows != [["softens","reshape","retains-chain"],["crosslinked","permanent-shape","does-not-commonly-soften"],["elastic","deform","recover"]] then throw "polymer class distinctions erased"
 pure (a,b,c,rows.eraseDups.length == 3)
def graded (ls : Names) (ns : List Int) : Except String (Names × List Nat × List (String × String) × Rat × Bool) := do
 if ls.length < 2 || ls.length != ns.length || !distinct ls then throw "graded path incomplete"
 let xs ← ns.mapM (fun n => pos n "property count")
 if xs.eraseDups.length < 2 then throw "gradient absent"
 pure (ls,xs,ls.zip (ls.drop 1),ratio (xs.getLast?.getD 0) (xs.headD 0),true)
def cellular (n l c : Int) (rs : Names) (a : String) : Except String (Nat × Nat × Nat × Names × String × Rat × Bool) := do
 let x ← pos n "nodes"
 let y ← pos l "links"
 let z ← pos c "cells"
 if rs.isEmpty || a.isEmpty then throw "architected material record incomplete"
 pure (x,y,z,rs,a,ratio y (x+y+z),true)
end SFT.Materials.ClassLedgerLaws
