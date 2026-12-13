from pathlib import Path
import sys,json,itertools,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
import sft.chemistry
sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ExactAtom,ExactBond,MolecularGraph,exact_similarity_vector
from sft.engine.exact import PositiveCount
q=lambda x:json.dumps(x,ensure_ascii=False);pc=lambda n:f'⟨{n},by decide⟩'
def sup(x):return '.count '+pc(x.value)if isinstance(x,PositiveCount)else 'structuralAbsence'
def term(g):
 a='['+','.join('⟨'+','.join([q(x.element),sup(x.isotope),q(x.charge_hand),sup(x.charge_magnitude),q(x.orientation)])+'⟩'for x in g.atoms)+']'
 b='['+','.join('⟨'+','.join([pc(x.left.value),pc(x.right.value),pc(x.order.value),q(x.orientation)])+'⟩'for x in g.bonds)+']';return '⟨'+a+','+b+'⟩'
graphs=[]
for n in range(1,5):
 pairs=list(itertools.combinations(range(1,n+1),2))
 for mask in range(1<<len(pairs)):
  graphs.append(MolecularGraph(tuple(ExactAtom('C')for _ in range(n)),tuple(ExactBond(PositiveCount(a),PositiveCount(b),PositiveCount(1))for k,(a,b)in enumerate(pairs)if mask&(1<<k))))
for atom in [ExactAtom('O'),ExactAtom('C',isotope=PositiveCount(13)),ExactAtom('C',charge_hand='gain',charge_magnitude=PositiveCount(1)),ExactAtom('C',charge_hand='loss',charge_magnitude=PositiveCount(2)),ExactAtom('C',orientation='fibre-a'),ExactAtom('α')]:
 for ends in [(1,2),(2,1)]:graphs.append(MolecularGraph((ExactAtom('C'),atom),(ExactBond(PositiveCount(ends[0]),PositiveCount(ends[1]),PositiveCount(2),'fibre-b'),)))
expected=[];inputs=[];names=['shared_atom_kinds','shared_bond_kinds','left_only_kinds','right_only_kinds']
for i,left in enumerate(graphs):
 for j,right in enumerate(graphs):
  v=exact_similarity_vector(left,right);row={n:getattr(v,n).value if isinstance(getattr(v,n),PositiveCount)else 'empty-One'for n in names};row['exact_identity']=v.exact_identity;expected.append({'ok':row});inputs.append((i,j))
(w/'similarity2070_cases_expected.json').write_text(json.dumps(expected)+'\n');(w/'similarity2070_cases_scope.json').write_text(json.dumps(dict(graphs=len(graphs),cases=len(inputs),scope='All ordered pairs of75simple carbon graphs through four vertices plus12element/isotope/charge/orientation/Unicode and reversed directed endpoint variants. All five original vector fields; original canonical operation unchanged.',source_sha256=hashlib.sha256((w/'pinned1312/sft/chemistry/computational_chemistry_laws_v1.py').read_bytes()).hexdigest()),indent=2)+'\n')
(r/'SimilarityProgram2070.lean').write_text('''import SFT.Chemistry.MolecularSimilarity
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.MolecularSimilarity
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def graphs : List Graph := ['''+',\n'.join(map(term,graphs))+''']
def inputs : List (Nat × Nat) := ['''+',\n'.join('('+str(i)+','+str(j)+')'for i,j in inputs)+''']
def supportValue : Support → Value
 | .emptyOne name=>.text name
 | .count n=>.integer n.value
def resultValue : Except String Vector → Value
 | .error e=>.object [("error",.text e)]
 | .ok v=>.object [("ok",.object [("shared_atom_kinds",supportValue v.sharedAtomKinds),("shared_bond_kinds",supportValue v.sharedBondKinds),("left_only_kinds",supportValue v.leftOnlyKinds),("right_only_kinds",supportValue v.rightOnlyKinds),("exact_identity",.boolean v.exactIdentity)])]
def main : IO Unit := IO.println (render (.array (inputs.map fun (i,j)=>
 match SFT.Chemistry.MolecularGraphEnumeration.atIndex graphs i,SFT.Chemistry.MolecularGraphEnumeration.atIndex graphs j with
 | some a,some b=>resultValue (exactSimilarityVector a b)
 | _,_=>.null)))
''')
s=(w/'build_reactiongraph2068_native.py').read_text().replace('reactiongraph2068_cases','similarity2070_cases').replace('ReactionGraphProgram2068','SimilarityProgram2070').replace('SFT.Chemistry.ReactionGraphCarrier','SFT.Chemistry.MolecularSimilarity').replace('analytical2068_program_native','analytical2070_program_native')
a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['reactiongraph2068_cases_native_build.json','atommapping2069_analysis_native_build.json','atommapping2069_custody_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/'build_similarity2070_native.py').write_text(s)
print('Prepared',len(inputs),'exact source comparisons',flush=True)
