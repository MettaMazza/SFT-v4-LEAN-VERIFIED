import SFT.Host.Utf8Read
import SFT.Chemistry.ChemicalAlgorithmCorrespondence
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.ChemicalAlgorithmCorrespondence
def positive (n : Nat) : Except String SFT.Physics.CapabilityValues.PositiveCount :=
 if h:0<n then .ok ⟨n,h⟩ else .error "positive count required"
def support (j : SFT.Host.EntryIO.Json) : Except String Support := do
 let n ← j.getNat?
 if n==0 then return structuralAbsence else return .count (← positive n)
def atom (j : SFT.Host.EntryIO.Json) : Except String Atom := do
 let a ← j.getArr?
 constructAtom (← a[0]!.getStr?) (← support a[1]!) (← a[2]!.getStr?) (← support a[3]!) (← a[4]!.getStr?)
def bond (j : SFT.Host.EntryIO.Json) : Except String Bond := do
 let b ← j.getArr?
 constructBond (← b[0]!.getNat? >>= positive) (← b[1]!.getNat? >>= positive) (← b[2]!.getNat? >>= positive) (← b[3]!.getStr?)
def graph (j : SFT.Host.EntryIO.Json) : Except String Graph := do
 let atoms ← j.getObjValAs? (Array SFT.Host.EntryIO.Json) "atoms"
 let bonds ← j.getObjValAs? (Array SFT.Host.EntryIO.Json) "bonds"
 constructGraph (← atoms.toList.mapM atom) (← bonds.toList.mapM bond)
open SFT.Chemistry.MolecularGraphEnumeration
 def supportValue : Support → Value
 | .emptyOne _=>.integer 0
 | .count n=>.integer (.ofNat n.value)
def graphValue (g : Graph) : Value := .object [
 ("atoms",.array (g.atoms.map fun a=>.array [.text a.element,supportValue a.isotope,.text a.chargeHand,supportValue a.chargeMagnitude,.text a.orientation])),
 ("bonds",.array (g.bonds.map fun b=>.array [.integer (.ofNat b.left.value),.integer (.ofNat b.right.value),.integer (.ofNat b.order.value),.text b.orientation]))]
def codeValue (c : Code) : Value := .array [
 .array (c.atomWord.map fun row=>.array (row.map .text)),
 .array (c.bondWord.map fun (left,right,order,orientation)=>.array [.integer (.ofNat left),.integer (.ofNat right),.integer (.ofNat order),.text orientation])]
def inputRow (j : SFT.Host.EntryIO.Json) : Except String (Graph × List SFT.Physics.CapabilityValues.PositiveCount) := do
 let g ← j.getObjVal? "graph" >>= graph
 let ps ← j.getObjValAs? (Array SFT.Host.EntryIO.Json) "permutation"
 return (g,← ps.toList.mapM fun p=>p.getNat? >>= positive)
def outputRow (g : Graph) (ps : List SFT.Physics.CapabilityValues.PositiveCount) : Value :=
 match classicalQuantumCorrespondence g ps,transformed g ps with
 | .ok (a,b),.ok carrier=>.object [("ok",.array [codeValue a,codeValue b]),("transformed",graphValue carrier)]
 | .error e,_=>.object [("error",.text e)]
 | _,.error e=>.object [("transformation_error",.text e)]
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/algorithm2074_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let inputs ← IO.ofExcept (rows.toList.mapM inputRow)
 SFT.Host.EntryIO.println (render (.array (inputs.map fun (g,ps)=>outputRow g ps)))
