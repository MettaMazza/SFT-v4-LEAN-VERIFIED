from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
def sub(s):return s.replace('ElectroanalyticalResponse','AnalyticalPerformanceBudget').replace('electroanalytical2043','performance2047').replace('electroanalytical2044','performance2048').replace('Program2043','Program2047').replace('Program2044','Program2048').replace('analytical2043','analytical2047')
(r/'AnalyticalPerformanceBudgetProgram2047.lean').write_text(sub((r/'ElectroanalyticalResponseProgram2043.lean').read_text()))
for kind in ['build','check']:
 p=w/(f'{kind}_electroanalytical2043_program'+('_native.py'if kind=='build'else'.py'));s=sub(p.read_text()).replace('SPECS_BY_NUMBER["020"]','SPECS_BY_NUMBER["022"]')
 if kind=='build':s=s.replace("'chromatography2040_resolved_native_build.json'","'chromatography2040_resolved_native_build.json','electrophoretic2041_program_native_build.json','electrophoretic2042_resolved_native_build.json','electroanalytical2043_program_native_build.json','electroanalytical2044_resolved_native_build.json'")
 (w/(f'{kind}_performance2047_program'+('_native.py'if kind=='build'else'.py'))).write_text(s)
data=json.loads((w/'performance2047_custody_input.json').read_text());data['analysis_document']=json.loads((w/'infraredline2030_empirical_input.json').read_text())['analysis_document'];(w/'performance2047_empirical_input.json').write_text(json.dumps(data,ensure_ascii=False))
s=(w/'bind_rotationalline2036_reuse.py').read_text().replace('rotationalline2035','performance2047').replace('rotationalline2036','performance2048').replace('RotationalSpectrumLine','AnalyticalPerformanceBudget');s=s[:s.index("s=(r/'AnalyticalPerformanceBudgetValidationProgram2035.lean')")];exec(s,{})
s=sub((r/'ElectroanalyticalResponseResolvedProgram2044.lean').read_text());a=s.index(' let viewsRaw ←');b=s.index(' let before ←',a);s=s[:a]+s[b:];s=s.replace('(XrayDiffractionJSON.view analysis) inputs','(XrayDiffractionJSON.view analysis)');(r/'AnalyticalPerformanceBudgetResolvedProgram2048.lean').write_text(s)
s=(w/'build_performance2047_program_native.py').read_text().replace("visit('SFT.Chemistry.AnalyticalPerformanceBudgetEvidence')","visit('SFT.Chemistry.AnalyticalPerformanceBudgetValidation')").replace('performance2047_program','performance2048_resolved').replace('AnalyticalPerformanceBudgetProgram2047','AnalyticalPerformanceBudgetResolvedProgram2048');s=s.replace('priorStamp=prior.with_name',"if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2047_validation_native')/(module+'.c')\n  priorStamp=prior.with_name");(w/'build_performance2048_resolved_native.py').write_text(s)
s=sub((w/'audit_electroanalytical2044_full.py').read_text()).replace(',2043)',',2047)').replace("('AnalyticalTerminalCoordinate',2029),",'').replace('new_declarations=110,reused_declarations=44','new_declarations=117,reused_declarations=37').replace('PASS154declarations:110new/44reused','PASS154declarations:117new/37reused');(w/'audit_performance2048_full.py').write_text(s)
s=sub((w/'check_electroanalytical2044_resolved.py').read_text());a=s.index('views=json.loads');b=s.index('with(w/',a);s=s[:a]+s[b:];s=s.replace('summary_fields=9','summary_fields=10').replace('pdf_pages=90','dependency_audits=3,prior_claims=10').replace('fresh_electroanalytical_specific','fresh_performance_specific');(w/'check_performance2048_resolved.py').write_text(s)
s=sub((w/'continue_electroanalytical2044.py').read_text()).replace('2043_audit','2047_audit')
a=s.index("for kind in ['Grammar'");b=s.index("subprocess.run([sys.executable,'work/audit",a)
s=s[:a]+'''for kind in ['Grammar','Evidence','Analysis']:
 p=w/f'AnalyticalPerformanceBudget{kind}2047_audit.json'
 while not p.exists():time.sleep(5)
 assert json.loads(p.read_text())['status']=='PASS'
with(w/'performance2047_rest_build.log').open('w')as f:subprocess.run([sys.executable,'work/build_performance2047_rest.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
'''+s[b:];(w/'continue_performance2048.py').write_text(s)
print('Prepared exact021 programme, resolved selection/custody runners and guarded continuation')

s=(w/'audit_multimodal2046_full.py').read_text().replace('MultimodalMolecularIdentity','AnalyticalPerformanceBudget').replace('multimodal2046','performance2048').replace(',2045)',',2047)').replace('==154','==156').replace('new_declarations=117','new_declarations=119').replace('PASS154declarations:117new','PASS156declarations:119new');(w/'audit_performance2048_full.py').write_text(s)
