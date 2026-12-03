from pathlib import Path
import json,itertools,sys
w=Path('work');r=w/'turn1064_recovery';s=(w/'prepare_similarity2070_cases.py').read_text();s=s[:s.index('expected=[]')];ns={};exec(s,ns)
from sft.chemistry.computational_chemistry_laws_v1 import classical_quantum_correspondence, MolecularGraph, ExactBond
PC=ns['PositiveCount'];sv=lambda x:x.value if isinstance(x,PC)else 0
def encode(g):return dict(atoms=[[a.element,sv(a.isotope),a.charge_hand,sv(a.charge_magnitude),a.orientation]for a in g.atoms],bonds=[[b.left.value,b.right.value,b.order.value,b.orientation]for b in g.bonds])
inputs=[];expected=[]
for g in ns['graphs']:
 n=len(g.atoms);orders=list(itertools.permutations(range(1,n+1)))+[(),tuple(range(1,n)),tuple([1]*n+[1]),tuple(range(1,n+2))]
 for order in orders:
  inputs.append(dict(graph=encode(g),permutation=order))
  try:
   result=classical_quantum_correspondence(g,tuple(PC(x)for x in order))
   inverse={old:new for new,old in enumerate(order,1)}
   carried=MolecularGraph(tuple(g.atoms[old-1]for old in order),tuple(ExactBond(PC(inverse[b.left.value]),PC(inverse[b.right.value]),b.order,b.orientation)for b in g.bonds))
   expected.append({'ok':result,'transformed':encode(carried)})
  except ValueError as e:expected.append({'error':str(e)})
(w/'algorithm2074_cases_input.json').write_text(json.dumps(inputs,ensure_ascii=False));(w/'algorithm2074_cases_expected.json').write_text(json.dumps(expected,ensure_ascii=False));print('Prepared',len(inputs),'complete sourceoutputs andretainedtransformedcarriers',flush=True)
base=(r/'PropertyInputProgram2072.lean').read_text().split('def main :')[0].replace('SymbolicPropertyConnectivity','ChemicalAlgorithmCorrespondence')
base+='''open SFT.Chemistry.MolecularGraphEnumeration
 def supportValue : Support → Value
 | .emptyOne _=>.integer 0
 | .count n=>.integer (.ofNat n.value)
def graphValue (g : Graph) : Value := .object [
 ("atoms",.array (g.atoms.map fun a=>.array [.text a.element,supportValue a.isotope,.text a.chargeHand,supportValue a.chargeMagnitude,.text a.orientation])),
 ("bonds",.array (g.bonds.map fun b=>.array [.integer (.ofNat b.left.value),.integer (.ofNat b.right.value),.integer (.ofNat b.order.value),.text b.orientation]))]
def codeValue (c : Code) : Value := .array [
 .array (c.atomWord.map fun row=>.array (row.map .text)),
 .array (c.bondWord.map fun (left,right,order,orientation)=>.array [.integer (.ofNat left),.integer (.ofNat right),.integer (.ofNat order),.text orientation])]
def inputRow (j : Lean.Json) : Except String (Graph × List SFT.Physics.CapabilityValues.PositiveCount) := do
 let g ← j.getObjVal? "graph" >>= graph
 let ps ← j.getObjValAs? (Array Lean.Json) "permutation"
 return (g,← ps.toList.mapM fun p=>p.getNat? >>= positive)
def outputRow (g : Graph) (ps : List SFT.Physics.CapabilityValues.PositiveCount) : Value :=
 match classicalQuantumCorrespondence g ps,transformed g ps with
 | .ok (a,b),.ok carrier=>.object [("ok",.array [codeValue a,codeValue b]),("transformed",graphValue carrier)]
 | .error e,_=>.object [("error",.text e)]
 | _,.error e=>.object [("transformation_error",.text e)]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/algorithm2074_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let inputs ← IO.ofExcept (rows.toList.mapM inputRow)
 IO.println (render (.array (inputs.map fun (g,ps)=>outputRow g ps)))
'''
(r/'AlgorithmProgram2074.lean').write_text(base)
s=(w/'build_applicability2073_native.py').read_text().replace('PredictionApplicability','ChemicalAlgorithmCorrespondence').replace('Applicability','Algorithm').replace('applicability2073','algorithm2074').replace('2073','2074');a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['property2072_cases_native_build.json','applicability2073_cases_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/'build_algorithm2074_native.py').write_text(s)
