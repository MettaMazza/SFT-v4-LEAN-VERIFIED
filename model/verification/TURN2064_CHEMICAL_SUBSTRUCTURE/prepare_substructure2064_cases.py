from pathlib import Path
import sys,json,itertools,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
import sft.chemistry
sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ExactAtom,ExactBond,MolecularGraph,subgraph_embeddings
from sft.engine.exact import PositiveCount
q=lambda x:json.dumps(x,ensure_ascii=False)
pc=lambda x:f'⟨{x},by decide⟩'
def support(x):return pc(x.value) if isinstance(x,PositiveCount) else None
def supterm(x):return '.count '+pc(x.value) if isinstance(x,PositiveCount) else 'structuralAbsence'
def term(g):
 atoms='['+','.join('⟨'+','.join([q(a.element),supterm(a.isotope),q(a.charge_hand),supterm(a.charge_magnitude),q(a.orientation)])+'⟩'for a in g.atoms)+']'
 bonds='['+','.join('⟨'+','.join([pc(b.left.value),pc(b.right.value),pc(b.order.value),q(b.orientation)])+'⟩'for b in g.bonds)+']'
 return '⟨'+atoms+','+bonds+'⟩'
graphs=[]
for n in range(1,5):
 pairs=list(itertools.combinations(range(1,n+1),2))
 for mask in range(1<<len(pairs)):
  graphs.append(MolecularGraph(tuple(ExactAtom('C')for _ in range(n)),tuple(ExactBond(PositiveCount(a),PositiveCount(b),PositiveCount(1))for j,(a,b)in enumerate(pairs)if mask&(1<<j))))
# Every complete atom field and bond label has its own held distinction.
variants=[ExactAtom('O'),ExactAtom('C',isotope=PositiveCount(13)),ExactAtom('C',charge_hand='gain',charge_magnitude=PositiveCount(1)),ExactAtom('C',charge_hand='loss',charge_magnitude=PositiveCount(2)),ExactAtom('C',orientation='fibre-a'),ExactAtom('C',orientation='fibre-b'),ExactAtom('C',orientation='coincident')]
extra=[MolecularGraph((a,),())for a in variants]
for orientation in ['unresolved','fibre-a','fibre-b','coincident']:
 for order in [1,2,3]:extra.append(MolecularGraph((ExactAtom('C'),ExactAtom('C')),(ExactBond(PositiveCount(2),PositiveCount(1),PositiveCount(order),orientation),)))
queries=graphs[:11]+extra;targets=graphs+extra
expected=[subgraph_embeddings(a,b)for a in queries for b in targets]
(w/'substructure2064_cases_expected.json').write_text(json.dumps(expected)+'\n')
(w/'substructure2064_cases_scope.json').write_text(json.dumps(dict(queries=len(queries),targets=len(targets),comparisons=len(expected),source='sft/chemistry/computational_chemistry_laws_v1.py:subgraph_embeddings',sha256=hashlib.sha256((w/'pinned1312/sft/chemistry/computational_chemistry_laws_v1.py').read_bytes()).hexdigest(),cases='All simple C graphs through four vertices as targets, all through three as queries; isotope, element, charge hand/magnitude, atom orientation, reversed bond endpoints, bond order and orientation variants; includes query-larger-than-target, no hits, multiple hits, isolated query and non-induced target.'),indent=2)+'\n')
(r/'ChemicalSubstructureProgram2064.lean').write_text('''import SFT.Chemistry.ChemicalSubstructure
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.ChemicalSubstructure
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def queries : List Graph := ['''+',\n'.join(map(term,queries))+''']
def targets : List Graph := ['''+',\n'.join(map(term,targets))+''']
def resultValue (witnesses : List Witness) : Value := .array (witnesses.map fun witness =>
 .array (witness.map fun (q,t) => .array [.integer q,.integer t]))
def main : IO Unit := IO.println (render (.array (queries.flatMap fun query =>
 targets.map fun target => resultValue (subgraphEmbeddings query target))))
''')
s=(w/'build_isomorphism2063_analysis_native.py').read_text().replace('isomorphism2063_analysis','substructure2064_cases').replace('MolecularGraphIsomorphismAnalysisProgram2063','ChemicalSubstructureProgram2064').replace('MolecularGraphIsomorphismAnalysis','ChemicalSubstructure').replace('analytical2062_program_native','analytical2064_program_native')
(w/'build_substructure2064_native.py').write_text(s)
print(len(expected),'original source comparisons prepared')
