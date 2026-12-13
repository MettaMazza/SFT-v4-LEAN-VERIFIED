from pathlib import Path
import sys,json,itertools,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
import sft.chemistry
sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ExactAtom,ExactBond,MolecularGraph,enumerate_constitutional_graphs
from sft.engine.exact import PositiveCount
q=lambda x:json.dumps(x,ensure_ascii=False)
cases=[()]+[xs for n in range(1,5)for xs in itertools.product(['C','N','O','F'],repeat=n)]+[('C',)*5,('C','C','C','C','O'),('S','P','H','Cl'),('Br','I'),('Xe','Xe','C'),('1',),('C','1'),('','C'),('α','C'),('B','B','H')]
def result(xs):
 try:
  gs=enumerate_constitutional_graphs(xs)
  return dict(ok=[dict(atoms=[list(a.label)for a in g.atoms],bonds=[[b.left.value,b.right.value,b.order.value,b.orientation]for b in g.bonds])for g in gs])
 except Exception as ex:return dict(error=str(ex))
expected=[result(xs)for xs in cases]
connect=[];native=[]
pc=lambda n:f'⟨{n},by decide⟩'
for n in range(1,5):
 pairs=list(itertools.combinations(range(1,n+1),2))
 for mask in range(1<<len(pairs)):
  edges=[p for j,p in enumerate(pairs)if mask&(1<<j)]
  g=MolecularGraph(tuple(ExactAtom('C')for _ in range(n)),tuple(ExactBond(PositiveCount(a),PositiveCount(b),PositiveCount(1))for a,b in edges))
  atoms='['+','.join('⟨"C",structuralAbsence,"neutral",structuralAbsence,"unresolved"⟩'for _ in range(n))+']'
  bonds='['+','.join('⟨'+pc(a)+','+pc(b)+','+pc(1)+',"unresolved"⟩'for a,b in edges)+']'
  native.append('⟨'+atoms+','+bonds+'⟩');connect.append(dict(runtime=g.connected(),trace=g.connected()))
(w/'constitutional2065_cases_expected.json').write_text(json.dumps(dict(enumerations=expected,connectivity=connect))+'\n')
(w/'constitutional2065_cases_scope.json').write_text(json.dumps(dict(enumerations=len(cases),connectivity=len(connect),element_supports=cases,source_sha256=hashlib.sha256((w/'pinned1312/sft/chemistry/computational_chemistry_laws_v1.py').read_bytes()).hexdigest(),scope='Exact representative graph order and atom/bond fields, not counts alone. All C/N/O/F supports through four atoms;five-atom C/O cases;every valence entry/default;empty/invalid/Unicode element cases. Connectivity runtime and finite trace compared on all75simple graphs through four vertices.'),indent=2)+'\n')
(r/'ConstitutionalIsomerProgram2065.lean').write_text('''import SFT.Chemistry.ConstitutionalIsomer
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.ConstitutionalIsomer
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def supports : List (List String) := '''+q(cases)+'''
def connectivityGraphs : List Graph := ['''+',\n'.join(native)+''']
def graphValue (graph : Graph) : Value := .object [
 ("atoms",.array (graph.atoms.map fun a=>.array ((atomLabel a).map Value.text))),
 ("bonds",.array (graph.bonds.map fun b=>.array [.integer b.left.value,.integer b.right.value,.integer b.order.value,.text b.orientation]))]
def resultValue : Except String (List Graph) → Value
 | .error e=>.object [("error",.text e)]
 | .ok graphs=>.object [("ok",.array (graphs.map graphValue))]
def main : IO Unit := do
 let enumeration := supports.map fun xs=>resultValue (enumerateConstitutionalGraphs xs)
 let connectivity := connectivityGraphs.map fun graph=>
  let observed := connectedResult graph (connectedSteps graph (graph.atoms.length+1) initialConnected)
  .object [("runtime",.boolean (connected graph)),("trace",match observed with | none=>.null | some result=>.boolean result)]
 IO.println (render (.object [("enumerations",.array enumeration),("connectivity",.array connectivity)]))
''')
s=(w/'build_substructure2064_native.py').read_text().replace('substructure2064_cases','constitutional2065_cases').replace('ChemicalSubstructureProgram2064','ConstitutionalIsomerProgram2065').replace('ChemicalSubstructure','ConstitutionalIsomer').replace('analytical2064_program_native','analytical2065_program_native')
a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['graph2053_runtime_native_build.json','substructure2064_cases_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:]
(w/'build_constitutional2065_native.py').write_text(s)
print('Prepared',len(cases),'original enumerations and',len(connect),'connectivity cases',flush=True)
