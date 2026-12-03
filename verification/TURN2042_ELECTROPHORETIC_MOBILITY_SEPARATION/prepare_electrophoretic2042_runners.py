from pathlib import Path
import sys,json,hashlib
w=Path('work');r=w/'turn1064_recovery'
def sub(s):return s.replace('ElectronNeutronDiffraction','ElectrophoreticMobilitySeparation').replace('electronneutron2037','electrophoretic2041').replace('electronneutron2038','electrophoretic2042').replace('Program2037','Program2041').replace('Program2038','Program2042').replace('analytical2037','analytical2041')
sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));from pypdf import PdfReader
base='experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/';surfaces=[];ids=[]
for name in ['nist-srm-1980-electrophoretic-mobility.pdf','nist-sp260-209-zeta-mobility.pdf']:
 p=w/'pinned_analytical2029'/(base+name);pages=[page.extract_text()for page in PdfReader(p).pages];surfaces.append(dict(path=base+name,kind='pdf',pages=pages));ids.append(dict(path=base+name,sha256=hashlib.sha256(p.read_bytes()).hexdigest(),bytes=p.stat().st_size))
assert sum(len(x['pages'])for x in surfaces)==67
out=Path('/Volumes/One Touch/SFT native runtime/electrophoretic2041_source_views.json');out.write_text(json.dumps(dict(surfaces=surfaces,source_identities=ids),ensure_ascii=False));link=w/'electrophoretic2041_source_views.json'
if not link.exists():link.symlink_to(out)
(w/'electrophoretic2041_source_views_report.json').write_text(json.dumps(dict(status='PASS',pdf_pages=[len(x['pages'])for x in surfaces],source_identities=ids,view_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),boundary='Original pypdf full page projection; native code derives page lengths and exact original sum67 condition'),indent=2)+'\n')
(r/'ElectrophoreticMobilitySeparationProgram2041.lean').write_text(sub((r/'ElectronNeutronDiffractionProgram2037.lean').read_text()))
for kind in ['build','check']:
 s=sub((w/(f'{kind}_electronneutron2037_program'+('_native.py'if kind=='build'else'.py'))).read_text()).replace('SPECS_BY_NUMBER["017"]','SPECS_BY_NUMBER["019"]')
 if kind=='build':s=s.replace("'rotationalline2036_resolved_native_build.json'","'rotationalline2036_resolved_native_build.json','electronneutron2037_program_native_build.json','electronneutron2038_resolved_native_build.json','chromatography2039_program_native_build.json','chromatography2040_resolved_native_build.json'")
 (w/(f'{kind}_electrophoretic2041_program'+('_native.py'if kind=='build'else'.py'))).write_text(s)
data=json.loads((w/'electrophoretic2041_custody_input.json').read_text());data['analysis_document']=json.loads((w/'infraredline2030_empirical_input.json').read_text())['analysis_document'];(w/'electrophoretic2041_empirical_input.json').write_text(json.dumps(data,ensure_ascii=False))
s=(w/'bind_rotationalline2036_reuse.py').read_text().replace('rotationalline2035','electrophoretic2041').replace('rotationalline2036','electrophoretic2042').replace('RotationalSpectrumLine','ElectrophoreticMobilitySeparation');s=s[:s.index("s=(r/'ElectrophoreticMobilitySeparationValidationProgram2035.lean')")];exec(s,{})
s=sub((r/'ElectronNeutronDiffractionResolvedProgram2038.lean').read_text());a=s.index(' let nodes :');b=s.index(' let inputs :',a);s=s[:a]+s[b:];s=s.replace(' nodes inputs',' inputs');(r/'ElectrophoreticMobilitySeparationResolvedProgram2042.lean').write_text(s)
s=(w/'build_electrophoretic2041_program_native.py').read_text().replace("visit('SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence')","visit('SFT.Chemistry.ElectrophoreticMobilitySeparationValidation')").replace('electrophoretic2041_program','electrophoretic2042_resolved').replace('ElectrophoreticMobilitySeparationProgram2041','ElectrophoreticMobilitySeparationResolvedProgram2042');s=s.replace('priorStamp=prior.with_name',"if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2041_validation_native')/(module+'.c')\n  priorStamp=prior.with_name");(w/'build_electrophoretic2042_resolved_native.py').write_text(s)
s=sub((w/'audit_electronneutron2038_full.py').read_text()).replace(',2037)',',2041)').replace('==156','==154').replace('new_declarations=112','new_declarations=110').replace('PASS156declarations:112new','PASS154declarations:110new');(w/'audit_electrophoretic2042_full.py').write_text(s)
s=sub((w/'check_electronneutron2038_resolved.py').read_text()).replace('summary_fields=10','summary_fields=9').replace('html_nodes=3476,pdf_pages=[6,7]','pdf_pages=67').replace('fresh_electron_neutron_specific','fresh_electrophoretic_specific');(w/'check_electrophoretic2042_resolved.py').write_text(s)
s=(w/'continue_chromatography2040.py').read_text().replace('ChromatographicRetentionResolution','ElectrophoreticMobilitySeparation').replace('chromatography2039','electrophoretic2041').replace('chromatography2040','electrophoretic2042').replace('2039_audit','2041_audit');(w/'continue_electrophoretic2042.py').write_text(s)
print('Prepared original two PDF projections and native runners', [len(x['pages'])for x in surfaces])
