from pathlib import Path
import sys,json,itertools,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
import sft.chemistry
sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ExactAtom,ExactBond,MolecularGraph,enumerate_stereoisomers
from sft.engine.exact import PositiveCount
q=lambda x:json.dumps(x,ensure_ascii=False);pc=lambda n:f'⟨{n},by decide⟩'
def sup(x):return '.count '+pc(x.value)if isinstance(x,PositiveCount)else 'structuralAbsence'
def term(g):
 atoms='['+','.join('⟨'+','.join([q(a.element),sup(a.isotope),q(a.charge_hand),sup(a.charge_magnitude),q(a.orientation)])+'⟩'for a in g.atoms)+']'
 bonds='['+','.join('⟨'+','.join([pc(b.left.value),pc(b.right.value),pc(b.order.value),q(b.orientation)])+'⟩'for b in g.bonds)+']'
 return '⟨'+atoms+','+bonds+'⟩'
def gv(g):return dict(atoms=[list(a.label)for a in g.atoms],bonds=[[b.left.value,b.right.value,b.order.value,b.orientation]for b in g.bonds])
graphs=[]
for n in range(1,5):
 pairs=list(itertools.combinations(range(1,n+1),2))
 for mask in range(1<<len(pairs)):
  graphs.append(MolecularGraph(tuple(ExactAtom('C')for _ in range(n)),tuple(ExactBond(PositiveCount(a),PositiveCount(b),PositiveCount(1))for j,(a,b)in enumerate(pairs)if mask&(1<<j))))
variants=[ExactAtom('O'),ExactAtom('C',isotope=PositiveCount(13)),ExactAtom('C',charge_hand='gain',charge_magnitude=PositiveCount(1)),ExactAtom('C',charge_hand='loss',charge_magnitude=PositiveCount(2)),ExactAtom('C',orientation='fibre-a'),ExactAtom('C',orientation='fibre-b'),ExactAtom('C',orientation='coincident')]
for atom in variants:graphs.append(MolecularGraph((atom,ExactAtom('C')),(ExactBond(PositiveCount(2),PositiveCount(1),PositiveCount(2),'fibre-b'),)))
expected=[];native=[];description=[]
for gi,g in enumerate(graphs):
 n=len(g.atoms);centres=[tuple(i+1for i in range(n)if mask&(1<<i))for mask in range(1<<n)]+[(1,1),(n+1,),tuple(range(n,0,-1))]
 for positions in centres:
  cs=tuple(PositiveCount(p)for p in positions)
  try:out=dict(ok=[gv(x)for x in enumerate_stereoisomers(g,cs)])
  except Exception as ex:out=dict(error=str(ex))
  expected.append(out);native.append('('+str(gi)+',['+','.join(pc(p)for p in positions)+'])');description.append([gi,positions])
(w/'stereoisomer2066_cases_expected.json').write_text(json.dumps(expected)+'\n')
(w/'stereoisomer2066_cases_scope.json').write_text(json.dumps(dict(graphs=len(graphs),cases=len(expected),inputs=description,source_sha256=hashlib.sha256((w/'pinned1312/sft/chemistry/computational_chemistry_laws_v1.py').read_bytes()).hexdigest(),scope='All centre subsets on all75simple C graphs through four vertices, reverse centre orders,duplicates,out-of-range;7field-preservation variants. Exact representative atom/bond labels and ordering, not counts alone.'),indent=2)+'\n')
(r/'StereoisomerProgram2066.lean').write_text('''import SFT.Chemistry.StereoisomerEnumeration
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.StereoisomerEnumeration
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def inputGraphs : List Graph := ['''+',\n'.join(map(term,graphs))+''']
def inputs : List (Nat × List SFT.Physics.CapabilityValues.PositiveCount) := ['''+',\n'.join(native)+''']
def graphValue (graph : Graph) : Value := .object [
 ("atoms",.array (graph.atoms.map fun a=>.array ((atomLabel a).map Value.text))),
 ("bonds",.array (graph.bonds.map fun b=>.array [.integer b.left.value,.integer b.right.value,.integer b.order.value,.text b.orientation]))]
def resultValue : Except String (List Graph) → Value
 | .error e=>.object [("error",.text e)]
 | .ok graphs=>.object [("ok",.array (graphs.map graphValue))]
def main : IO Unit := IO.println (render (.array (inputs.map fun (index,centres)=>
 match SFT.Chemistry.MolecularGraphEnumeration.atIndex inputGraphs index with
 | none=>.object [("missing_graph",.integer index)]
 | some graph=>resultValue (enumerateStereoisomers graph centres))))
''')
s=(w/'build_constitutional2065_native.py').read_text().replace('constitutional2065_cases','stereoisomer2066_cases').replace('ConstitutionalIsomerProgram2065','StereoisomerProgram2066').replace("visit('SFT.Chemistry.ConstitutionalIsomer')","visit('SFT.Chemistry.StereoisomerEnumeration')").replace('analytical2065_program_native','analytical2066_program_native')
a=s.index('records=[];objects=[]');s=s[:a]+'''extra=json.loads((w/'constitutional2065_cases_native_build.json').read_text());assert extra['status']=='PASS'
for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/'build_stereoisomer2066_native.py').write_text(s)
print('Prepared',len(expected),'source comparisons',flush=True)
