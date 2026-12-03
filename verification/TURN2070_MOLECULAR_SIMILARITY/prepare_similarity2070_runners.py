from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for kind in ['Analysis','Custody']:
 s=(r/('Conformer'+kind+'Program2067.lean')).read_text().replace('ConformerEnumeration','MolecularSimilarity').replace('conformer2067','similarity2070')
 if kind=='Analysis':
  a=s.index(' let tamperedRecords');b=s.index(' IO.println',a)
  s=s[:a]+''' let identifiers (xs : List Int) : XrayDiffractionJSON.Document := .object [("IdentifierList",.object [("CID",.array (xs.map fun n=>.scalar (.integer n)))])]
 let repeated := records.map fun row=>{row with document:=identifiers (List.replicate 100 2244)}
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) repeated texts)
 let wrongFirst := records.map fun row=>{row with document:=identifiers ((List.range 100).map Int.ofNat)}
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) wrongFirst texts)
'''+s[b:]
 (r/('Similarity'+kind+'Program2070.lean')).write_text(s)
s=(r/'ConformerEntryProgram2067.lean').read_text().replace('ConformerEnumeration','MolecularSimilarity');(r/'SimilarityEntryProgram2070.lean').write_text(s)
for kind,mod,runner in [('analysis','Analysis','Analysis'),('custody','Validation','Custody'),('entry','Evidence','Entry')]:
 s=(w/f'build_conformer2067_{kind}_native.py').read_text().replace('conformer2067_'+kind,'similarity2070_'+kind).replace('Conformer'+runner+'Program2067','Similarity'+runner+'Program2070').replace('ConformerEnumeration'+mod,'MolecularSimilarity'+mod).replace('analytical2067_program_native','analytical2070_program_native')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['reactiongraph2068_analysis_native_build.json','reactiongraph2068_custody_native_build.json','atommapping2069_analysis_native_build.json','atommapping2069_custody_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/f'build_similarity2070_{kind}_native.py').write_text(s)
def encode(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',list(map(encode,x))]
 return ['object',[[k,encode(v)]for k,v in x.items()]]
data=json.loads((w/'graph2052_analysis_input.json').read_text());path='experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-similarity-capture-url.json';data['records']=[dict(path=path,document=encode(json.loads((w/'pinned1312'/path).read_text())))];data['texts']=[];(w/'similarity2070_analysis_input.json').write_text(json.dumps(data))
