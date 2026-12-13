from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for old,new in [('ChemicalSubstructureEntryProgram2064','ConstitutionalIsomerEntryProgram2065'),('ChemicalSubstructureAnalysisProgram2064','ConstitutionalIsomerAnalysisProgram2065'),('ChemicalSubstructureCustodyProgram2064','ConstitutionalIsomerCustodyProgram2065')]:
 s=(r/(old+'.lean')).read_text().replace('ChemicalSubstructure','ConstitutionalIsomer').replace('substructure2064','constitutional2065')
 (r/(new+'.lean')).write_text(s)
for old,new,oldrunner,newrunner,oldmodule,newmodule in [('substructure2064_entry','constitutional2065_entry','ChemicalSubstructureEntryProgram2064','ConstitutionalIsomerEntryProgram2065','ChemicalSubstructureEvidence','ConstitutionalIsomerEvidence'),('substructure2064_analysis','constitutional2065_analysis','ChemicalSubstructureAnalysisProgram2064','ConstitutionalIsomerAnalysisProgram2065','ChemicalSubstructureAnalysis','ConstitutionalIsomerAnalysis'),('substructure2064_custody','constitutional2065_custody','ChemicalSubstructureCustodyProgram2064','ConstitutionalIsomerCustodyProgram2065','ChemicalSubstructureValidation','ConstitutionalIsomerValidation')]:
 s=(w/('build_'+old+'_native.py')).read_text().replace(old,new).replace(oldrunner,newrunner).replace(oldmodule,newmodule).replace('analytical2064_program_native','analytical2065_program_native')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['substructure2064_entry_program_native_build.json','substructure2064_analysis_native_build.json','substructure2064_custody_native_build.json','constitutional2065_cases_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:]
 (w/('build_'+new+'_native.py')).write_text(s)
s=(w/'prepare_substructure2064_custody.py').read_text().replace('substructure2064','constitutional2065').replace("['003']","['004']");(w/'prepare_constitutional2065_custody.py').write_text(s)
data=json.loads((w/'graph2052_analysis_input.json').read_text());snap=w/'pinned1312/experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1'
def doc(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,float):return ['decimal',str(x)]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',list(map(doc,x))]
 if isinstance(x,dict):return ['object',[[k,doc(v)]for k,v in x.items()]]
 raise TypeError(x)
files=[snap/'pubchem-c3h8o-formula-census-capture-url.json',*snap.glob('pubchem-c3h8o-linked-cid-*-json.json')]
data['records']=[dict(path=str(p.relative_to(w/'pinned1312')),document=doc(json.loads(p.read_text())))for p in files];data['texts']=[]
(w/'constitutional2065_analysis_input.json').write_text(json.dumps(data))
