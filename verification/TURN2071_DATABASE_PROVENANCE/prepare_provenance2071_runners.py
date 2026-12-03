from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for kind in ['Analysis','Custody','Entry']:
 s=(r/f'Similarity{kind}Program2070.lean').read_text().replace('MolecularSimilarity','DatabaseProvenance').replace('similarity2070','provenance2071')
 if kind=='Analysis':
  a=s.index(' let fewer');b=s.index(' IO.println',a)
  s=s[:a]+''' let fewer := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) (records.filter fun row=>!SFT.Host.Text.equal row.path (chebiPath 15377)) texts)
 let changed := records.map fun row=>if SFT.Host.Text.equal row.path (chebiPath 15377) then {row with document:=.object [("default_structure",.object [("standard_inchi_key",.scalar (.text "changed"))])]} else row
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) changed texts)
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) [] texts)
'''+s[b:]
 (r/f'Provenance{kind}Program2071.lean').write_text(s)
for kind in ['analysis','custody','entry']:
 s=(w/f'build_similarity2070_{kind}_native.py').read_text().replace('MolecularSimilarity','DatabaseProvenance').replace('Similarity','Provenance').replace('similarity2070','provenance2071').replace('2070','2071')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['similarity2070_analysis_native_build.json','similarity2070_custody_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:]
 (w/f'build_provenance2071_{kind}_native.py').write_text(s)
def encode(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,float):return ['decimal',str(x)]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',list(map(encode,x))]
 return ['object',[[k,encode(v)]for k,v in x.items()]]
data=json.loads((w/'graph2052_analysis_input.json').read_text());root=w/'pinned1312';folder=root/'experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1'
paths=sorted(folder.glob('pubchem-cid-*-full-2d-capture-url.json'))+[folder/f'chebi-{cid}-record-capture-url.json'for cid in [15377,16236,15347,16716]]
assert len(paths)==16
data['records']=[dict(path=str(p.relative_to(root)),document=encode(json.loads(p.read_text())))for p in paths];data['texts']=[]
(w/'provenance2071_analysis_input.json').write_text(json.dumps(data))
