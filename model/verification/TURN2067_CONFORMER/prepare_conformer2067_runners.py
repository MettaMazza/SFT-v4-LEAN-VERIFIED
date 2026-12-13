from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for kind in ['Analysis','Custody']:
 s=(r/('Stereoisomer'+kind+'Program2066.lean')).read_text().replace('StereoisomerEnumeration','ConformerEnumeration').replace('stereoisomer2066','conformer2067')
 if kind=='Analysis':
  a=s.index(' let descriptorRecord');b=s.index(' IO.println',a)
  s=s[:a]+''' let tamperedRecords := records.map fun row=>if SFT.Host.Text.equal row.path conformersPath then
  {row with document := .object [("InformationList",.object [("Information",.array [.object [("ConformerID",.array (List.replicate 10 (.scalar (.text "duplicate"))))]])])]} else row
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) tamperedRecords texts)
 let badRotors := records.map fun row=>if SFT.Host.Text.equal row.path aspirinPath then
  {row with document := .object [("PC_Compounds",.array [.object [("props",.array [])]])]} else row
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) badRotors texts)
'''+s[b:]
 (r/('Conformer'+kind+'Program2067.lean')).write_text(s)
for kind,mod in [('analysis','Analysis'),('custody','Validation')]:
 s=(w/f'build_stereoisomer2066_{kind}_native.py').read_text().replace('stereoisomer2066_'+kind,'conformer2067_'+kind).replace('Stereoisomer'+('Analysis'if kind=='analysis'else 'Custody')+'Program2066','Conformer'+('Analysis'if kind=='analysis'else 'Custody')+'Program2067').replace('StereoisomerEnumeration'+mod,'ConformerEnumeration'+mod).replace('analytical2066_program_native','analytical2067_program_native')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['stereoisomer2066_analysis_native_build.json','stereoisomer2066_custody_native_build.json','conformer2067_cases_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/f'build_conformer2067_{kind}_native.py').write_text(s)
s=(r/'StereoisomerEntryProgram2066.lean').read_text().replace('StereoisomerEnumeration','ConformerEnumeration');(r/'ConformerEntryProgram2067.lean').write_text(s)
s=(w/'build_stereoisomer2066_entry_native.py').read_text().replace('stereoisomer2066_entry','conformer2067_entry').replace('StereoisomerEntryProgram2066','ConformerEntryProgram2067').replace('StereoisomerEnumeration','ConformerEnumeration').replace('analytical2066_program_native','analytical2067_program_native');(w/'build_conformer2067_entry_native.py').write_text(s)

from decimal import Decimal
def encode(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,Decimal):return ['decimal',str(x)]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',list(map(encode,x))]
 return ['object',[[k,encode(v)]for k,v in x.items()]]
data=json.loads((w/'graph2052_analysis_input.json').read_text());data['records']=[]
for name in ['pubchem-aspirin-conformers-capture-url.json','pubchem-cid-2244-full-2d-capture-url.json']:
 path='experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/'+name
 data['records'].append(dict(path=path,document=encode(json.loads((w/'pinned1312'/path).read_text(),parse_float=Decimal))))
data['texts']=[];(w/'conformer2067_analysis_input.json').write_text(json.dumps(data))
