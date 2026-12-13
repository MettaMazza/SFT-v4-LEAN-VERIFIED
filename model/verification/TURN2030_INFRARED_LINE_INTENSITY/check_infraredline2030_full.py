from pathlib import Path
import json,hashlib,subprocess,sys
w=Path('work');r=w/'turn1064_recovery';mods=[('AnalyticalTerminalCoordinate',2029),('InfraredLineIntensityGrammar',2029),('InfraredLineIntensityEvidence',2029),('InfraredLineIntensityAnalysis',2030),('InfraredLineIntensityExperiment',2030),('InfraredLineIntensityValidation',2030)]
hashes={};decls=[]
for m,t in mods:
 a=json.loads((w/f'{m}{t}_audit.json').read_text());assert a['status']=='PASS' and a['axiom_dependencies']==[]
 p=r/a['module'];assert hashlib.sha256(p.read_bytes()).hexdigest()==a['sha256'];hashes[a['module']]=a['sha256'];decls += ['SFT.Chemistry.'+m+'.'+n for n in a['declarations']]
for m in ['XrayDiffractionAnalysis','XrayDiffractionJSON','MassIsotopeFragmentAnalysis']:
 p=r/f'SFT/Chemistry/{m}.lean';hashes[str(p.relative_to(r))]=hashlib.sha256(p.read_bytes()).hexdigest()
(w/'infraredline2030_full_audit_report.json').write_text(json.dumps(dict(status='PASS',declarations=decls,count=len(decls),source_sha256=hashes,axioms=[],scope='117 new declarations; reused source-prefix/JCAMP dependencies transitively audited through these declarations'),indent=2)+'\n')
with(w/'infraredline2030_full_output.json').open('w')as out,(w/'infraredline2030_full_execution.log').open('w')as err:
 subprocess.run([sys.executable,'work/build_infraredline2030_validation_native.py','--execute'],stdout=out,stderr=err,check=True)
a=json.loads((w/'infraredline2030_full_output.json').read_text());e=json.loads((w/'infraredline2030_analysis_expected.json').read_text());assert {k:a[k]for k in e}==e
empirical=json.loads((w/'infraredline2030_original_empirical.json').read_text());assert a['empirical']==empirical,[k for k in empirical if a['empirical'].get(k)!=empirical[k]]
exp=json.loads((w/'infraredline2030_experiment_expected.json').read_text());assert {k:a[k]for k in exp}==exp
for scope,metrics in [('analysis',dict(summary_fields=len(e['summary']),targets=len(e['checks']),omission_rejected=a['omission_rejected'],source_artifacts=218,infrared_records=63)),('empirical',dict(fields=len(empirical),messages=len(empirical['measurements']))),('experiment',dict(instructions=len(exp['program']['instructions']),registration_fields=len(exp['registration'])))]:
 report=dict(status='PASS',source_sha256=hashes,all_fields_and_hashes_match=True,full_native_source_prefix_executed=True,**metrics);(w/f'infraredline2030_{scope}_report.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS',scope,metrics,flush=True)
