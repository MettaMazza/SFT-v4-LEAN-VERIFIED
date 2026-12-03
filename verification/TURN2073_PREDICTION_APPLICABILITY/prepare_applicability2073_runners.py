from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for kind in ['Analysis','Custody','Entry']:
 s=(r/f'Property{kind}Program2072.lean').read_text().replace('SymbolicProperty','PredictionApplicability').replace('property2072','applicability2073')
 if kind=='Analysis':
  a=s.index(' let tampered');b=s.index(' IO.println',a)
  s=s[:a]+''' let changed := records.map fun row=>{row with document:=.object [("Fault",.object [("Message",.scalar (.text "Changed"))])]}
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) changed texts)
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) [] texts)
'''+s[b:]
 (r/f'Applicability{kind}Program2073.lean').write_text(s)
for kind in ['analysis','custody','entry']:
 s=(w/f'build_property2072_{kind}_native.py').read_text().replace('SymbolicProperty','PredictionApplicability').replace('Property','Applicability').replace('property2072','applicability2073').replace('2072','2073')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['property2072_analysis_native_build.json','property2072_custody_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/f'build_applicability2073_{kind}_native.py').write_text(s)
def encode(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',list(map(encode,x))]
 return ['object',[[k,encode(v)]for k,v in x.items()]]
data=json.loads((w/'graph2052_analysis_input.json').read_text());root=w/'pinned1312';folder=root/'experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1';paths=sorted(folder.glob('pubchem-cid-*-full-2d-property-url.json'));assert len(paths)==12
data['records']=[dict(path=str(p.relative_to(root)),document=encode(json.loads(p.read_text())))for p in paths];data['texts']=[];(w/'applicability2073_analysis_input.json').write_text(json.dumps(data))
