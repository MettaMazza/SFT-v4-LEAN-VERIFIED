from pathlib import Path
import sys,json,hashlib
w=Path('work');r=w/'turn1064_recovery'
def sub(s):return s.replace('ElectronNeutronDiffraction','ElectroanalyticalResponse').replace('electronneutron2037','electroanalytical2043').replace('electronneutron2038','electroanalytical2044').replace('Program2037','Program2043').replace('Program2038','Program2044').replace('analytical2037','analytical2043')
sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));from pypdf import PdfReader
base='experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/';surfaces=[];ids=[]
for name in ['iupac-electrochemical-methods-2019.pdf','nist-voltammetric-lod-study.cfm']:
 p=w/'pinned_analytical2029'/(base+name);pages=[page.extract_text()for page in PdfReader(p).pages];surfaces.append(dict(path=base+name,kind='pdf',pages=pages));ids.append(dict(path=base+name,sha256=hashlib.sha256(p.read_bytes()).hexdigest(),bytes=p.stat().st_size))
assert sum(len(x['pages'])for x in surfaces)==90
out=Path('/Volumes/One Touch/SFT native runtime/electroanalytical2043_source_views.json');out.write_text(json.dumps(dict(surfaces=surfaces,source_identities=ids),ensure_ascii=False));link=w/'electroanalytical2043_source_views.json'
if not link.exists():link.symlink_to(out)
(w/'electroanalytical2043_source_views_report.json').write_text(json.dumps(dict(status='PASS',pdf_pages=[len(x['pages'])for x in surfaces],source_identities=ids,view_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),boundary='Original pypdf full page projection; native code derives page lengths and exact original sum90 condition'),indent=2)+'\n')
(r/'ElectroanalyticalResponseProgram2043.lean').write_text(sub((r/'ElectronNeutronDiffractionProgram2037.lean').read_text()))
for kind in ['build','check']:
 s=sub((w/(f'{kind}_electronneutron2037_program'+('_native.py'if kind=='build'else'.py'))).read_text()).replace('SPECS_BY_NUMBER["017"]','SPECS_BY_NUMBER["020"]')
 if kind=='build':s=s.replace("'rotationalline2036_resolved_native_build.json'","'rotationalline2036_resolved_native_build.json','electronneutron2037_program_native_build.json','electronneutron2038_resolved_native_build.json','chromatography2039_program_native_build.json','chromatography2040_resolved_native_build.json'")
 (w/(f'{kind}_electroanalytical2043_program'+('_native.py'if kind=='build'else'.py'))).write_text(s)
data=json.loads((w/'electroanalytical2043_custody_input.json').read_text());data['analysis_document']=json.loads((w/'infraredline2030_empirical_input.json').read_text())['analysis_document'];(w/'electroanalytical2043_empirical_input.json').write_text(json.dumps(data,ensure_ascii=False))
s=(w/'bind_rotationalline2036_reuse.py').read_text().replace('rotationalline2035','electroanalytical2043').replace('rotationalline2036','electroanalytical2044').replace('RotationalSpectrumLine','ElectroanalyticalResponse');s=s[:s.index("s=(r/'ElectroanalyticalResponseValidationProgram2035.lean')")];exec(s,{})
s=sub((r/'ElectronNeutronDiffractionResolvedProgram2038.lean').read_text());a=s.index(' let nodes :');b=s.index(' let inputs :',a);s=s[:a]+s[b:];s=s.replace(' nodes inputs',' inputs');(r/'ElectroanalyticalResponseResolvedProgram2044.lean').write_text(s)
s=(w/'build_electroanalytical2043_program_native.py').read_text().replace("visit('SFT.Chemistry.ElectroanalyticalResponseEvidence')","visit('SFT.Chemistry.ElectroanalyticalResponseValidation')").replace('electroanalytical2043_program','electroanalytical2044_resolved').replace('ElectroanalyticalResponseProgram2043','ElectroanalyticalResponseResolvedProgram2044');s=s.replace('priorStamp=prior.with_name',"if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2043_validation_native')/(module+'.c')\n  priorStamp=prior.with_name");(w/'build_electroanalytical2044_resolved_native.py').write_text(s)
s=sub((w/'audit_electronneutron2038_full.py').read_text()).replace(',2037)',',2043)').replace('==156','==154').replace('new_declarations=112','new_declarations=110').replace('PASS156declarations:112new','PASS154declarations:110new');(w/'audit_electroanalytical2044_full.py').write_text(s)
s=sub((w/'check_electronneutron2038_resolved.py').read_text()).replace('summary_fields=10','summary_fields=9').replace('html_nodes=3476,pdf_pages=[6,7]','pdf_pages=90').replace('fresh_electron_neutron_specific','fresh_electroanalytical_specific');(w/'check_electroanalytical2044_resolved.py').write_text(s)
s=(w/'continue_chromatography2040.py').read_text().replace('ChromatographicRetentionResolution','ElectroanalyticalResponse').replace('chromatography2039','electroanalytical2043').replace('chromatography2040','electroanalytical2044').replace('2039_audit','2043_audit');(w/'continue_electroanalytical2044.py').write_text(s)
print('Prepared original two PDF projections and native runners', [len(x['pages'])for x in surfaces])
