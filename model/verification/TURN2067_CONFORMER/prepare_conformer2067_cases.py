from pathlib import Path
import sys,json,itertools,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
import sft.chemistry
sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ExactBond,enumerate_conformer_words
from sft.engine.exact import PositiveCount
q=lambda x:json.dumps(x);pc=lambda n:f'⟨{n},by decide⟩'
bonds=[ExactBond(PositiveCount(a),PositiveCount(b),PositiveCount(o),h) for a,b in [(1,2),(2,1),(1,3),(3,1),(2,3)] for o in [1,2] for h in ['coincident','fibre-a','fibre-b']]
inputs=[()]+[(b,)for b in bonds]+list(itertools.product(bonds,repeat=2))
inputs += [tuple(ExactBond(PositiveCount(i+1),PositiveCount(i+2),PositiveCount(1))for i in range(n))for n in range(3,11)]
expected=[]
for rotors in inputs:
 try:expected.append({'ok':[[[v.family,v.label]for v in word]for word in enumerate_conformer_words(rotors)]})
 except Exception as e:expected.append({'error':str(e)})
(w/'conformer2067_cases_expected.json').write_text(json.dumps(expected)+'\n')
(w/'conformer2067_cases_scope.json').write_text(json.dumps({'cases':len(inputs),'source_sha256':hashlib.sha256((w/'pinned1312/sft/chemistry/computational_chemistry_laws_v1.py').read_bytes()).hexdigest(),'scope':'Empty support; all one/two-rotor sequences over endpoint reversal, order and orientation variants; distinct chain supports of length3 through10; exact HeldLabel families, labels and word order.'},indent=2)+'\n')
term=lambda b:'⟨'+','.join([pc(b.left.value),pc(b.right.value),pc(b.order.value),q(b.orientation)])+'⟩'
(r/'ConformerProgram2067.lean').write_text('''import SFT.Chemistry.ConformerEnumeration
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.ConformerEnumeration
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def inputs : List (List Bond) := ['''+',\n'.join('['+','.join(map(term,rs))+']'for rs in inputs)+''']
def resultValue : Except String (List (List SFT.Physics.CapabilityValues.HeldLabel)) → Value
 | .error e=>.object [("error",.text e)]
 | .ok words=>.object [("ok",.array (words.map fun word=>.array (word.map fun v=>.array [.text v.family,.text v.label])))]
def main : IO Unit := IO.println (render (.array (inputs.map fun rs=>resultValue (enumerateConformerWords rs))))
''')
s=(w/'build_stereoisomer2066_native.py').read_text().replace('stereoisomer2066_cases','conformer2067_cases').replace('StereoisomerProgram2066','ConformerProgram2067').replace('SFT.Chemistry.StereoisomerEnumeration','SFT.Chemistry.ConformerEnumeration').replace('analytical2066_program_native','analytical2067_program_native')
a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['stereoisomer2066_cases_native_build.json','stereoisomer2066_analysis_native_build.json','stereoisomer2066_custody_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/'build_conformer2067_native.py').write_text(s)
print('Prepared',len(inputs),'exact comparisons')
