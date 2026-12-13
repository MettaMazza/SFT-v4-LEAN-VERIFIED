from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for kind in ['Analysis','Custody','Entry']:
 s=(r/f'Provenance{kind}Program2071.lean').read_text().replace('DatabaseProvenance','ChemicalAlgorithmCorrespondence').replace('provenance2071','algorithm2074')
 if kind=='Analysis':
  a=s.index(' let fewer');b=s.index(' IO.println',a)
  s=s[:a]+''' let fewer := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) (records.drop 1) texts)
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) records (texts.map fun row=>{row with contents:=""}))
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) [] texts)
'''+s[b:]
 (r/f'Algorithm{kind}Program2074.lean').write_text(s)
for kind in ['analysis','custody','entry']:
 s=(w/f'build_provenance2071_{kind}_native.py').read_text().replace('DatabaseProvenance','ChemicalAlgorithmCorrespondence').replace('Provenance','Algorithm').replace('provenance2071','algorithm2074').replace('2071','2074')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['property2072_analysis_native_build.json','property2072_custody_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/f'build_algorithm2074_{kind}_native.py').write_text(s)
# Reuse unchanged original12 JSON/SDF records, not the previous entry's4pair subset.
(w/'algorithm2074_analysis_input.json').write_bytes((w/'graph2052_analysis_input.json').read_bytes())
