import SFT.Host.CollectionOperations
import SFT.Host.ListIteration
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.Materials.NanoLedgerLaws
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.ListIteration
open SFT.Host.CollectionOperations
namespace SFT.Materials.ProcLedgerLaws
open MechanicalLedgerLaws (pos ratio)
abbrev Names := List String

def casting (a0 : Int) (b0 : Int) (c0 : Int) (rs p : Names) : Except String (Nat × Nat × Nat × Names × Names × Rat × Bool) := do
 let a ← pos a0 "charge"
 let b ← pos b0 "filled"
 let c ← pos c0 "retained"
 if b+c != a || rs.isEmpty || p.length < 2 then throw "casting history invalid"
 pure (a,b,c,rs,p,ratio b a,true)
def forming (a0 : Int) (x y l t : Names) : Except String (Nat × Names × Names × Names × Names × Bool × Bool) := do
 let a ← pos a0 "elements"
 if x.length != a || y.length != a || (x++y).any String.isEmpty || l.length < 2 || t.length < 2 then throw "forming history invalid"
 pure (a,x,y,l,t,x != y,true)
def machining (a0 : Int) (b0 : Int) (c0 : Int) (op tool : String) (p : Names) : Except String (Nat × Nat × Nat × String × String × Names × Rat × Bool) := do
 let a ← pos a0 "sites"
 let b ← pos b0 "intact"
 let c ← pos c0 "damaged"
 if b+c != a || op.isEmpty || tool.isEmpty || p.length < 2 then throw "machining state invalid"
 pure (a,b,c,op,tool,p,ratio c a,true)
def additive  (l m b p : Names) : Except String (Names × Names × Names × Names × Bool) := do
 if l.isEmpty || m.length != l.length || b.length != l.length || (l++m++b).any String.isEmpty || p.length < 2 then throw "additive history invalid"
 pure (l,m,b,p,true)
def thinFilm  (s : String) (l i g : Names) (m : String) : Except String (String × Names × Names × Names × String × Bool) := do
 if s.isEmpty || l.isEmpty || i.length != l.length || g.length < l.length || m.isEmpty then throw "thin-film history invalid"
 pure (s,l,i,g,m,true)
def joining (cs : Names) (a0 : Int) (b0 : Int) (c0 : Int) (s : String) (p : Names) : Except String (Names × Nat × Nat × Nat × String × Names × Rat × Bool) := do
 let a ← pos a0 "links"
 let b ← pos b0 "intact"
 let c ← pos c0 "broken"
 if cs.length < 2 || b+c != a || s.isEmpty || p.length < 2 then throw "joining record invalid"
 pure (cs,a,b,c,s,p,ratio b a,true)
def polymer (a0 : Int) (x y p t : Names) : Except String (Nat × Names × Names × Names × Names × Bool × Bool) := do
 let a ← pos a0 "chains"
 if x.length != a || y.length != a || p.length < 2 || t.length < 2 then throw "polymer processing invalid"
 pure (a,x,y,p,t,x != y,true)
def powder (a0 : Int) (b0 : Int) (c0 : Int) (d0 : Int) (p : Names) : Except String (Nat × Nat × Nat × Nat × Names × Rat × Bool) := do
 let a ← pos a0 "particles"
 let b ← pos b0 "compacted"
 let c ← pos c0 "uncompacted"
 let d ← pos d0 "pressure"
 if b+c != a || p.length < 2 then throw "powder processing invalid"
 pure (a,b,c,d,p,ratio b a,true)
def firstHit (test : Nat → Bool) : Nat → Nat → Option Nat
 | _, 0 => none
 | start, fuel+1 =>
   if test start then some start else firstHit test (start+1) fuel

def joint (a b i : Nat) : Bool := i%a == 0 && i%b == 0

def epitaxy (x y : Int) (s f o : String) : Except String (Nat × Nat × String × String × String × Nat × Bool) := do
 let a ← pos x "substrate period"
 let b ← pos y "film period"
 if s.isEmpty || f.isEmpty || s == f || o.isEmpty then throw "epitaxy record invalid"
 let n ← (firstHit (joint a b) 1 (a*b)).elim (throw "no joint recurrence") pure
 pure (a,b,s,f,o,n,true)
abbrev Trial := String × Names × String × String
def classKey (visible : Nat → Bool) (x : Names × String) :=
 let q := NanoLedgerLaws.quote visible
 let tailText := if x.1.length == 1 then ",), " else "), "
 SFT.Host.Text.join ["((", SFT.Host.Text.intercalate ", " (x.1.map q), tailText, q x.2, ")"]
def windowWith (visible : Nat → Bool) (xs : List Trial) : Except String (List Trial × List (Names × String) × Bool × Bool) := do
 if xs.length < 2 || (xs.map Prod.fst).eraseDups.length != xs.length ||
    xs.any (fun x => x.2.1.isEmpty || x.2.2.1.isEmpty || x.2.2.2.isEmpty) then throw "process window invalid"
 let pairs := xs.map (fun x => (x.2.1,x.2.2.1))
 let cs := SFT.MathematicsTranslation.FiniteSort.sort pairs.eraseDups (fun a b => textLE (classKey visible a) (classKey visible b))
 pure (xs,cs,true,cs.any (fun x => decide (pairs.count x > 1)))
def window := windowWith NanoLedgerLaws.printable
end SFT.Materials.ProcLedgerLaws
