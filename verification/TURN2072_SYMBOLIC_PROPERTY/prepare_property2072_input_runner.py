from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_similarity2070_cases.py').read_text();s=s[:s.index('expected=[]')].replace('exact_similarity_vector','symbolic_property_vector').replace('range(1,5)','range(1,6)');ns={};exec(s,ns)
PC=ns['PositiveCount'];sv=lambda x:x.value if isinstance(x,PC)else 0
rows=[dict(atoms=[[a.element,sv(a.isotope),a.charge_hand,sv(a.charge_magnitude),a.orientation]for a in g.atoms],bonds=[[b.left.value,b.right.value,b.order.value,b.orientation]for b in g.bonds])for g in ns['graphs']]
assert len(rows)==1111
(w/'property2072_graph_inputs.json').write_text(json.dumps(rows,ensure_ascii=False))
(r/'PropertyInputProgram2072.lean').write_text('''import SFT.Chemistry.SymbolicPropertyConnectivity
import Lean
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.SymbolicPropertyConnectivity
def positive (n : Nat) : Except String SFT.Physics.CapabilityValues.PositiveCount :=
 if h:0<n then .ok ⟨n,h⟩ else .error "positive count required"
def support (j : Lean.Json) : Except String Support := do
 let n ← j.getNat?
 if n==0 then return structuralAbsence else return .count (← positive n)
def atom (j : Lean.Json) : Except String Atom := do
 let a ← j.getArr?
 constructAtom (← a[0]!.getStr?) (← support a[1]!) (← a[2]!.getStr?) (← support a[3]!) (← a[4]!.getStr?)
def bond (j : Lean.Json) : Except String Bond := do
 let b ← j.getArr?
 constructBond (← b[0]!.getNat? >>= positive) (← b[1]!.getNat? >>= positive) (← b[2]!.getNat? >>= positive) (← b[3]!.getStr?)
def graph (j : Lean.Json) : Except String Graph := do
 let atoms ← j.getObjValAs? (Array Lean.Json) "atoms"
 let bonds ← j.getObjValAs? (Array Lean.Json) "bonds"
 constructGraph (← atoms.toList.mapM atom) (← bonds.toList.mapM bond)
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/property2072_graph_inputs.json"
 let input ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let graphs ← IO.ofExcept (input.toList.mapM graph)
 IO.println (render (.array (graphs.map fun g=>.array ((symbolicPropertyVector g).map fun (name,n)=>.array [.text name,.integer (.ofNat n)]))))
''')
s=(w/'build_property2072_native.py').read_text().replace('PropertyProgram2072','PropertyInputProgram2072').replace('property2072_cases_native','property2072_input_cases_native').replace("p=w/'property2072_cases_report.json'","p=w/'property2072_input_cases_report.json'")
(w/'build_property2072_input_native.py').write_text(s)
print('Prepared same1111graph inputs andsmallreader; existingrunner/source unchanged; no replacementjob launched')
