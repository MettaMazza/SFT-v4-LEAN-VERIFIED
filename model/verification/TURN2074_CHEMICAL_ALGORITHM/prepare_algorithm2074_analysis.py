from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.loads((w/'algorithm2074_spec.json').read_text())
s=(r/'SymbolicPropertyAnalysis.lean').read_text().replace('SymbolicPropertyAnalysis','ChemicalAlgorithmCorrespondenceAnalysis').replace('SFT-CHEM-SYMBOLIC-PROPERTY-EVALUATION-012',spec['claim_id']).replace('"012"','"014"')
s='\n'.join('def targetIds : List String := '+json.dumps([t['target_id']for t in spec['target_rows']])if l.startswith('def targetIds :')else l for l in s.splitlines())+'\n';(r/'ChemicalAlgorithmCorrespondenceAnalysis.lean').write_text(s)
