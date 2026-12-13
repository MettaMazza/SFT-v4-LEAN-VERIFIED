import SFT.Materials.MechanicalLedgerLaws
namespace SFT.Materials.BioLedgerLaws
open MechanicalLedgerLaws (pos ratio)
abbrev Names := List String
def compatibility (e c a : Int) (m i k : String) : Except String (Nat × Nat × Nat × String × String × String × Rat × Bool) := do
 let n ← pos e "exposures"
 let x ← pos c "compatible"
 let y ← pos a "adverse"
 if x+y != n || [m,i,k].any String.isEmpty then throw "interface ledger invalid"
 pure (n,x,y,m,i,k,ratio x n,true)
def resorption (i r b : Int) (products path : Names) : Except String (Nat × Nat × Nat × Names × Names × Rat × Bool) := do
 let n ← pos i "initial"
 let x ← pos r "retained"
 let y ← pos b "resorbed"
 if x+y != n || products.isEmpty || path.length < 2 then throw "resorption ledger invalid"
 pure (n,x,y,products,path,ratio y n,true)
def scaffold (p s l : Int) (classes path : Names) : Except String (Nat × Nat × Nat × Names × Names × Rat × Bool) := do
 let x ← pos p "pores"
 let y ← pos s "struts"
 let z ← pos l "links"
 if classes.isEmpty || path.length < 2 then throw "scaffold record incomplete"
 pure (x,y,z,classes,path,ratio x (x+y),true)
def adhesion (p a b : Int) (c m i : String) : Except String (Nat × Nat × Nat × String × String × String × Rat × Bool) := do
 let n ← pos p "presented"
 let x ← pos a "adherent"
 let y ← pos b "nonadherent"
 if x+y != n || [c,m,i].any String.isEmpty then throw "adhesion ledger invalid"
 pure (n,x,y,c,m,i,ratio x n,true)
def matching (a m t i : Int) (g : String) : Except String (Nat × Nat × Nat × Nat × String × Rat × Bool) := do
 let n ← pos a "applied"
 let x ← pos m "material"
 let y ← pos t "tissue"
 let z ← pos i "interface"
 if x+y+z != n || g.isEmpty then throw "mechanical interface ledger invalid"
 pure (n,x,y,z,g,ratio x n,true)
def releaseLedger (l r h : Int) (c : String) (path : Names) : Except String (Nat × Nat × Nat × String × Names × Rat × Bool) := do
 let n ← pos l "loaded"
 let x ← pos r "released"
 let y ← pos h "retained"
 if x+y != n || c.isEmpty || path.length < 2 then throw "release ledger invalid"
 pure (n,x,y,c,path,ratio x n,true)
def mineral (o m p : Int) (label form : String) : Except String (Nat × Nat × Nat × String × String × List Rat × Bool) := do
 let x ← pos o "organic"
 let y ← pos m "mineral"
 let z ← pos p "pore"
 if label.isEmpty || form.isEmpty then throw "mineralized material incomplete"
 pure (x,y,z,label,form,[x,y,z].map (fun a => ratio a (x+y+z)),true)
def provenanceLedger (i o : Int) (source : String) (path : Names) (state : String) : Except String (Nat × Nat × String × Names × String × Rat × Bool) := do
 let x ← pos i "inputs"
 let y ← pos o "outputs"
 if y > x || source.isEmpty || state.isEmpty || path.length < 3 then throw "biofabricated identity incomplete"
 pure (x,y,source,path,state,ratio y x,true)
end SFT.Materials.BioLedgerLaws

#print axioms SFT.Materials.BioLedgerLaws.releaseLedger
