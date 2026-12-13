import SFT.Host.RationalArithmetic
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.DegrLedgerLaws
open MechanicalLedgerLaws (pos ratio)
abbrev Names := List String

def oxidationRecords {α : Type} (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (p : List α) : Except String (Nat × Nat × Nat × Nat × List α × Rat × Bool) := do
 let a ← pos a0 "initial"
 let b ← pos b0 "substrate"
 let c ← pos c0 "scale"
 let d ← pos d0 "transport"
 if b+c != a || d > c || p.length < 2 then throw "oxidation ledger invalid"
 pure (a,b,c,d,p,ratio c a,true)
def oxidation (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (p : Names) : Except String (Nat × Nat × Nat × Nat × Names × Rat × Bool) :=
 oxidationRecords a0 b0 c0 d0 p
def corrosionRecords {α : Type} (a0 : Int) (b0 : Int) (c0 : Int) (p : List α) (m : String) : Except String (Nat × Nat × Nat × List α × String × Rat × Bool) := do
 let a ← pos a0 "exposed"
 let b ← pos b0 "retained"
 let c ← pos c0 "released"
 if b+c != a || p.length < 3 || m.isEmpty then throw "corrosion ledger invalid"
 pure (a,b,c,p,m,ratio c a,true)
def corrosion (a0 : Int) (b0 : Int) (c0 : Int) (p : Names) (m : String) : Except String (Nat × Nat × Nat × Names × String × Rat × Bool) :=
 corrosionRecords a0 b0 c0 p m
def passivation (a0 : Int) (b0 : Int) (c0 : Int) (f k : String) : Except String (Nat × Nat × Nat × String × String × Rat × Bool) := do
 let a ← pos a0 "sites"
 let b ← pos b0 "protected"
 let c ← pos c0 "broken"
 if b+c != a || f.isEmpty || k.isEmpty then throw "passivation ledger invalid"
 pure (a,b,c,f,k,ratio b a,true)
def stressRecords {α : Type} (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (m : String) (p : List α) : Except String (Nat × Nat × Nat × Nat × String × List α × Rat × Bool) := do
 let a ← pos a0 "links"
 let b ← pos b0 "intact"
 let c ← pos c0 "cracked"
 let d ← pos d0 "load"
 if b+c != a || m.isEmpty || p.length < 2 then throw "stress-corrosion ledger invalid"
 pure (a,b,c,d,m,p,ratio c a,true)
def stress (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (m : String) (p : Names) : Except String (Nat × Nat × Nat × Nat × String × Names × Rat × Bool) :=
 stressRecords a0 b0 c0 d0 m p
def uptakeRecords {α : Type} (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (e0 : Int) (p : List α) : Except String (Nat × Nat × Nat × Nat × Nat × List α × Rat × Bool) := do
 let a ← pos a0 "presented"
 let b ← pos b0 "absorbed"
 let c ← pos c0 "rejected"
 let d ← pos d0 "affected"
 let e ← pos e0 "unaffected"
 if b+c != a || d+e != b || p.length < 2 then throw "hydrogen ledger invalid"
 pure (a,b,c,d,e,p,ratio b a,true)
def uptake (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (e0 : Int) (p : Names) : Except String (Nat × Nat × Nat × Nat × Nat × Names × Rat × Bool) :=
 uptakeRecords a0 b0 c0 d0 e0 p
def wearRecords {α : Type} (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (s : String) (p : List α) : Except String (Nat × Nat × Nat × Nat × String × List α × List Rat × Bool) := do
 let a ← pos a0 "abrasive"
 let b ← pos b0 "adhesive"
 let c ← pos c0 "erosive"
 let d ← pos d0 "retained"
 if s.isEmpty || p.length < 2 then throw "wear ledger invalid"
 pure (a,b,c,d,s,p,[a,b,c,d].map (fun x => ratio x (a+b+c+d)),true)
def wear (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (s : String) (p : Names) : Except String (Nat × Nat × Nat × Nat × String × Names × List Rat × Bool) :=
 wearRecords a0 b0 c0 d0 s p
def radiationRecords {α β : Type} (a0 : Int) (b0 : Int) (c0 : Int) (ls : List α) (e : String) (p : List β) : Except String (Nat × Nat × Nat × List α × String × List β × Rat × Bool) := do
 let a ← pos a0 "created"
 let b ← pos b0 "retained"
 let c ← pos c0 "recovered"
 if b+c != a || ls.isEmpty || e.isEmpty || p.length < 2 then throw "radiation ledger invalid"
 pure (a,b,c,ls,e,p,ratio c a,true)
def radiation (a0 : Int) (b0 : Int) (c0 : Int) (ls : Names) (e : String) (p : Names) : Except String (Nat × Nat × Nat × Names × String × Names × Rat × Bool) :=
 radiationRecords a0 b0 c0 ls e p
def ageingRecords {α β γ : Type} (first : β → Except String Rat) (second : γ → Except String Rat) (initial : β) (later : γ) (s : String) (p : List α) (d : String) : Except String (Rat × Rat × String × List α × String × Rat × Bool) := do
 let a ← first initial
 let b ← second later
 if a ≤ 0 || b ≤ 0 || a == b || s.isEmpty || p.length < 2 || !["increase","decrease"].contains d then throw "ageing record invalid"
 pure (a,b,s,p,d,b/a,true)
def ageing  (a b : Rat) (s : String) (p : Names) (d : String) : Except String (Rat × Rat × String × Names × String × Rat × Bool) :=
 ageingRecords (fun q => .ok q) (fun q => .ok q) a b s p d
def weatheringRecords {α β : Type} (a0 : Int) (b0 : Int) (c0 : Int) (fs : List α) (p : List β) : Except String (Nat × Nat × Nat × List α × List β × Rat × Bool) := do
 let a ← pos a0 "exposures"
 let b ← pos b0 "retained"
 let c ← pos c0 "changed"
 if b+c != a || fs.isEmpty || p.length < 2 then throw "weathering record invalid"
 pure (a,b,c,fs,p,ratio c a,true)
def weathering (a0 : Int) (b0 : Int) (c0 : Int) (fs p : Names) : Except String (Nat × Nat × Nat × Names × Names × Rat × Bool) :=
 weatheringRecords a0 b0 c0 fs p
def service (a0 : Int) (b0 : Int) (c0 : Int) (ts : List Int) (k s : String) : Except String (Nat × Nat × Nat × List Nat × String × String × Rat × Bool) := do
 let a ← pos a0 "specimens"
 let b ← pos b0 "failed"
 let c ← pos c0 "retained"
 let xs ← ts.mapM (fun x => pos x "observation time")
 if b+c != a || xs.length != a || k.isEmpty || s.isEmpty then throw "service-life evidence invalid"
 pure (a,b,c,xs,k,s,ratio b a,true)
end SFT.Materials.DegrLedgerLaws
