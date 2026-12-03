from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for old,new in [('ConstitutionalIsomerAnalysisProgram2065','StereoisomerAnalysisProgram2066'),('ConstitutionalIsomerCustodyProgram2065','StereoisomerCustodyProgram2066')]:
 s=(r/(old+'.lean')).read_text().replace('ConstitutionalIsomer','StereoisomerEnumeration').replace('constitutional2065','stereoisomer2066')
 if 'AnalysisProgram' in old:
  a=s.index(' let altered :=');b=s.index(' IO.println',a)
  s=s[:a]+''' let descriptorRecord (absolute connectivity : String) : XrayDiffractionJSON.Document := .object [("PC_Compounds",.array [.object [("props",.array [
  .object [("urn",.object [("label",.scalar (.text "SMILES")),("name",.scalar (.text "Absolute"))]),("value",.object [("sval",.scalar (.text absolute))])],
  .object [("urn",.object [("label",.scalar (.text "SMILES")),("name",.scalar (.text "Connectivity"))]),("value",.object [("sval",.scalar (.text connectivity))])]])]])]
 let altered := records.map fun row=>{row with document := descriptorRecord "C@CCC" "CCCC"}
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) altered texts)
 let equalReadings := records.map fun row=>{row with document := descriptorRecord "C@@@@@C" "C@@@@@C"}
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) equalReadings texts)
'''+s[b:]
  s=s.replace('("changed_counts_rejected",.boolean tampered)', '("changed_counts_rejected",.boolean tampered),("equal_readings_rejected",.boolean equalRejected)')
 (r/(new+'.lean')).write_text(s)
for old,new,oldrunner,newrunner,oldmodule,newmodule in [('constitutional2065_analysis','stereoisomer2066_analysis','ConstitutionalIsomerAnalysisProgram2065','StereoisomerAnalysisProgram2066','ConstitutionalIsomerAnalysis','StereoisomerEnumerationAnalysis'),('constitutional2065_custody','stereoisomer2066_custody','ConstitutionalIsomerCustodyProgram2065','StereoisomerCustodyProgram2066','ConstitutionalIsomerValidation','StereoisomerEnumerationValidation')]:
 s=(w/('build_'+old+'_native.py')).read_text().replace(old,new).replace(oldrunner,newrunner).replace(oldmodule,newmodule).replace('analytical2065_program_native','analytical2066_program_native')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['constitutional2065_analysis_native_build.json','constitutional2065_custody_native_build.json','stereoisomer2066_cases_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/('build_'+new+'_native.py')).write_text(s)
s=(w/'prepare_constitutional2065_custody.py').read_text().replace('constitutional2065','stereoisomer2066').replace("['004']","['005']");(w/'prepare_stereoisomer2066_custody.py').write_text(s)
data=json.loads((w/'graph2052_analysis_input.json').read_text());data['records']=[x for x in data['records']if 'pubchem-cid-5288826-full-2d-capture-url.json' in x['path']];assert len(data['records'])==1;data['texts']=[]
(w/'stereoisomer2066_analysis_input.json').write_text(json.dumps(data))
