from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_similarity2070_cases.py').read_text();s=s[:s.index('expected=[]')].replace('exact_similarity_vector','symbolic_property_vector').replace('range(1,5)','range(1,6)');ns={};exec(s,ns);graphs=ns['graphs'];term=ns['term'];source=ns['symbolic_property_vector']
(w/'property2072_cases_expected.json').write_text(json.dumps([list(map(list,source(g)))for g in graphs]))
(r/'PropertyProgram2072.lean').write_text('''import SFT.Chemistry.SymbolicPropertyConnectivity
open SFT.Host.Canonical SFT.Chemistry.MolecularGraphCarrier SFT.Chemistry.SymbolicPropertyConnectivity
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def graphs : List Graph := ['''+',\n'.join(map(term,graphs))+''']
def main : IO Unit := IO.println (render (.array (graphs.map fun g=>.array ((symbolicPropertyVector g).map fun (name,n)=>.array [.text name,.integer (.ofNat n)]))))
''')
s=(w/'build_provenance2071_native.py').read_text().replace('DatabaseProvenance','SymbolicPropertyConnectivity').replace('Provenance','Property').replace('provenance2071','property2072').replace('2071','2072');(w/'build_property2072_native.py').write_text(s)
(w/'property2072_cases_scope.json').write_text(json.dumps(dict(cases=len(graphs),scope='All1099simple carbon graphs through5vertices plus12element,isotope,charge,orientation,Unicode,reversed-endpoint variants; exact sorted full property vectors.')))
print(len(graphs))
