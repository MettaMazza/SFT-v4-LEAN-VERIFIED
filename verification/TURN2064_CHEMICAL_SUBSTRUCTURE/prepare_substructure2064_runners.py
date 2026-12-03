from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for old,new in [('MolecularGraphIsomorphismProgram2062','ChemicalSubstructureEntryProgram2064'),('MolecularGraphIsomorphismAnalysisProgram2063','ChemicalSubstructureAnalysisProgram2064'),('MolecularGraphIsomorphismCustodyProgram2063','ChemicalSubstructureCustodyProgram2064')]:
 s=(r/(old+'.lean')).read_text().replace('MolecularGraphIsomorphism','ChemicalSubstructure').replace('isomorphism2063','substructure2064').replace('work/graph2052_analysis_input.json','work/substructure2064_analysis_input.json')
 if 'AnalysisProgram' in old:
  a=s.index(' let altered :=');b=s.index(' IO.println',a)
  s=s[:a]+''' let altered := records.map fun row=>{row with document := .object [("IdentifierList",.object [("CID",.array (List.replicate 100 (.scalar (.integer 2244))))])]}
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) altered texts)
'''+s[b:]
 (r/(new+'.lean')).write_text(s)
for old,new,oldrunner,newrunner,oldmodule,newmodule in [('isomorphism2062','substructure2064_entry','MolecularGraphIsomorphismProgram2062','ChemicalSubstructureEntryProgram2064','MolecularGraphIsomorphismEvidence','ChemicalSubstructureEvidence'),('isomorphism2063_analysis','substructure2064_analysis','MolecularGraphIsomorphismAnalysisProgram2063','ChemicalSubstructureAnalysisProgram2064','MolecularGraphIsomorphismAnalysis','ChemicalSubstructureAnalysis'),('isomorphism2063_custody','substructure2064_custody','MolecularGraphIsomorphismCustodyProgram2063','ChemicalSubstructureCustodyProgram2064','MolecularGraphIsomorphismValidation','ChemicalSubstructureValidation')]:
 s=(w/('build_'+old+'_native.py')).read_text().replace(old,new).replace(oldrunner,newrunner).replace(oldmodule,newmodule).replace('analytical2062_program_native','analytical2064_program_native')
 # Add validated latest objects without renaming any retained receipt paths.
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['isomorphism2063_analysis_native_build.json','isomorphism2063_custody_native_build.json','substructure2064_cases_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:]
 (w/('build_'+new+'_native.py')).write_text(s)
s=(w/'prepare_isomorphism2063_custody.py').read_text().replace('isomorphism2063','substructure2064').replace("['002']","['003']");(w/'prepare_substructure2064_custody.py').write_text(s)
data=json.loads((w/'graph2052_analysis_input.json').read_text())
path='experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-substructure-capture-url.json'
def doc(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',list(map(doc,x))]
 if isinstance(x,dict):return ['object',[[k,doc(v)]for k,v in x.items()]]
 raise TypeError(x)
data['records']=[dict(path=path,document=doc(json.loads((w/'pinned1312'/path).read_text())))];data['texts']=[]
(w/'substructure2064_analysis_input.json').write_text(json.dumps(data))
