from pathlib import Path
import json,itertools,sys,hashlib
w=Path('work');r=w/'turn1064_recovery';e=r/'verification/TURN1195_GRAPH_COMPONENTS';q=lambda x:json.dumps(x,ensure_ascii=False);pc=lambda n:f'⟨{n},by decide⟩'
expected=json.loads((e/'graph1312_cases_expected.json').read_text())[55:];assert len(expected)==150
native=[]
def term(elements,edges):
 atoms='['+','.join('⟨'+q(a)+',structuralAbsence,"neutral",structuralAbsence,"unresolved"⟩'for a in elements)+']'
 bonds='['+','.join('⟨'+pc(a)+','+pc(b)+','+pc(1)+',"unresolved"⟩'for a,b in edges)+']'
 return '⟨'+atoms+','+bonds+'⟩'
for n in range(1,5):
 pairs=list(itertools.combinations(range(1,n+1),2))
 for mask in range(1<<len(pairs)):
  elements=['C'if i%2==0 else'H'for i in range(n)];edges=[p for j,p in enumerate(pairs)if mask&(1<<j)]
  for limit in [1,1000000]:native.append('graphResult '+term(elements,edges)+' '+str(n+1)+' '+pc(limit))
assert len(native)==150
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ExactAtom,ExactBond,MolecularGraph,_refined_cells,canonical_graph_code
from sft.engine.exact import PositiveCount
from math import factorial,prod
newcases=[]
for n,kind in [(5,'path'),(6,'path'),(8,'path'),(10,'path'),(6,'star'),(10,'isolated')]:
 elements=['C']*n;edges=[(i,i+1)for i in range(1,n)]if kind=='path'else[(1,i)for i in range(2,n+1)]if kind=='star'else[]
 g=MolecularGraph(tuple(ExactAtom(x)for x in elements),tuple(ExactBond(PositiveCount(a),PositiveCount(b),PositiveCount(1))for a,b in edges));cells=_refined_cells(g)
 labels=[a.label for a in g.atoms];signatures=[(labels[i-1],tuple(sorted((order,orientation,labels[j-1])for j,order,orientation in g.neighbours(i))))for i in range(1,n+1)];ordered=sorted(set(signatures));ranks=[ordered.index(s)+1for s in signatures]
 for limit in [1,1000000]:
  try:out={'ok':canonical_graph_code(g,PositiveCount(limit))}
  except Exception as ex:out={'error':str(ex)}
  expected.append(dict(initial=ranks,code=out,count=prod(factorial(len(c))for c in cells)))
  native.append('graphResult '+term(elements,edges)+' '+str(n+1)+' '+pc(limit));newcases.append(dict(atoms=n,shape=kind,limit=limit,source_cells=cells))
header='''import SFT.Chemistry.MolecularGraphCanonical
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier
open SFT.Chemistry.MolecularGraphEnumeration SFT.Chemistry.MolecularGraphRefinement
open SFT.Chemistry.MolecularGraphCanonical
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def codeValue (code : Code) : Value := .array [
 .array (code.atomWord.map fun row => .array (row.map Value.text)),
 .array (code.bondWord.map fun (a,b,c,d) => .array [.integer a,.integer b,.integer c,.text d])]
def codeResult : Except String Code → Value
 | .error error => .object [("error",.text error)]
 | .ok code => .object [("ok",codeValue code)]
def graphResult (graph : Graph) (observedSteps : Nat) (limit : SFT.Physics.CapabilityValues.PositiveCount) : Value :=
 match runSteps graph observedSteps .initial with
 | .initial | .refining _=>.object [("pending",.boolean true)]
 | .finished partition=>.object [
  ("initial",.array ((initialSuccessor graph).map fun n=>.integer (.ofNat n))),
  ("code",codeResult (enumerateCode graph partition limit)),("count",.integer (permutationCount partition))]
def main : IO Unit := IO.println (render (.array [
'''
(r/'MolecularGraphCanonicalProgram2051.lean').write_text(header+',\n'.join(native)+']))\n');(w/'graph2051_cases_expected.json').write_text(json.dumps(expected,indent=2)+'\n');(w/'graph2051_case_scope.json').write_text(json.dumps(dict(retained_original_outputs=150,new_original_cases=newcases,total=162,scope='Newly composed loop derives its own cells; no supplied source partition; observations at n+1 rounds on listed cases do not establish a universal round bound'),indent=2)+'\n')
s=(w/'build_performance2047_program_native.py').read_text().replace("visit('SFT.Chemistry.AnalyticalPerformanceBudgetEvidence')","visit('SFT.Chemistry.MolecularGraphCanonical')").replace('performance2047_program','graph2051_canonical').replace('AnalyticalPerformanceBudgetProgram2047','MolecularGraphCanonicalProgram2051').replace('analytical2047_program_native','analytical2051_program_native');(w/'build_graph2051_native.py').write_text(s)
print('Prepared162 source comparison cases;150previous source outputs reused,12new; all native partitions computed by the loop')
