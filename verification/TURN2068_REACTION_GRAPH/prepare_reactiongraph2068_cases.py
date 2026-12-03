from pathlib import Path
import sys,json,itertools,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
import sft.chemistry
sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ExactAtom,MolecularGraph,ReactionGraph
q=lambda x:json.dumps(x,ensure_ascii=False)
graphs=[MolecularGraph(tuple(ExactAtom(e)for e in es),())for es in [('C',),('O',),('C','O'),('O','C'),('C','C'),('α','Z'),('Z','α')]]
sides=[()]+[(g,)for g in graphs]+[(graphs[0],graphs[1]),(graphs[1],graphs[0]),(graphs[0],graphs[0])]
inputs=[];expected=[]
for i,left in enumerate(sides):
 for j,right in enumerate(sides):
  src=[(m,a)for m,g in enumerate(left,1)for a in range(1,len(g.atoms)+1)];dst=[(m,a)for m,g in enumerate(right,1)for a in range(1,len(g.atoms)+1)]
  exact=tuple(a+b for a,b in zip(src,dst))
  for mapping in [(),exact,tuple(reversed(exact)),exact+exact[:1],exact[:-1],((-1,0,1,1),),((1,1,0,-1),)]:
   inputs.append((i,j,mapping))
   try:
    x=ReactionGraph(left,right,mapping);expected.append({'ok':{'left':x.element_inventory(left),'right':x.element_inventory(right),'balanced':x.balanced(),'mapping_complete':x.mapping_complete(),'mapping':mapping}})
   except Exception as ex:expected.append({'error':str(ex)})
(w/'reactiongraph2068_cases_expected.json').write_text(json.dumps(expected)+'\n');(w/'reactiongraph2068_cases_scope.json').write_text(json.dumps({'cases':len(inputs),'scope':'Every pair of11held molecular sides with7mapping variants including exact/reordered/duplicate/omitted/negative/zero positions; exact sorted inventories,balance,mapping domain and stored rows.','source_sha256':hashlib.sha256((w/'pinned1312/sft/chemistry/computational_chemistry_laws_v1.py').read_bytes()).hexdigest()},indent=2)+'\n')
def graph(g):return '⟨['+','.join('⟨'+q(a.element)+',structuralAbsence,"neutral",structuralAbsence,"unresolved"⟩'for a in g.atoms)+'],[]⟩'
(r/'ReactionGraphProgram2068.lean').write_text('''import SFT.Chemistry.ReactionGraphCarrier
import SFT.Chemistry.MolecularGraphEnumeration
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.ReactionGraphCarrier
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def sides : List (List Graph) := ['''+',\n'.join('['+','.join(map(graph,x))+']'for x in sides)+''']
def inputs : List (Nat × Nat × List MappingRow) := ['''+',\n'.join('('+str(i)+','+str(j)+',['+','.join('('+','.join(str(z)if z>=0 else '('+str(z)+')'for z in row)+')'for row in mapping)+'])'for i,j,mapping in inputs)+''']
def inventoryValue (xs : List (String × Nat)) : Value := .array (xs.map fun (s,n)=>.array [.text s,.integer n])
def resultValue : Except String ReactionGraph → Value
 | .error e=>.object [("error",.text e)]
 | .ok r=>.object [("ok",.object [("left",inventoryValue (elementInventory r.reactants)),("right",inventoryValue (elementInventory r.products)),("balanced",.boolean (balanced r)),("mapping_complete",.boolean (mappingComplete r)),("mapping",.array (r.atomMapping.map fun (a,b,c,d)=>.array [.integer a,.integer b,.integer c,.integer d]))])]
def main : IO Unit := IO.println (render (.array (inputs.map fun (i,j,m)=>
 match SFT.Chemistry.MolecularGraphEnumeration.atIndex sides i,SFT.Chemistry.MolecularGraphEnumeration.atIndex sides j with
 | some a,some b=>resultValue (construct a b m)
 | _,_=>.null)))
''')
s=(w/'build_conformer2067_native.py').read_text().replace('conformer2067_cases','reactiongraph2068_cases').replace('ConformerProgram2067','ReactionGraphProgram2068').replace('SFT.Chemistry.ConformerEnumeration','SFT.Chemistry.ReactionGraphCarrier').replace('analytical2067_program_native','analytical2068_program_native')
s=s.replace("visit('SFT.Chemistry.ReactionGraphCarrier')","visit('SFT.Chemistry.ReactionGraphCarrier')\nvisit('SFT.Chemistry.MolecularGraphEnumeration')")
a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['conformer2067_cases_native_build.json','conformer2067_analysis_native_build.json','conformer2067_custody_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/'build_reactiongraph2068_native.py').write_text(s)
print('Prepared',len(inputs),'exact source cases')
