from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery';names=[];hashes={}
for mod,turn in [('FluorescenceYieldLifetime', 2027), ('FluorescenceYieldLifetimeGrammar', 2027), ('FluorescenceYieldLifetimeEvidence', 2027), ('FluorescenceYieldLifetimeAnalysis', 2027), ('FluorescenceYieldLifetimeExperiment', 2027), ('FluorescenceYieldLifetimeValidation', 2027), ('PhotoluminescenceSource', 2026), ('NMRSourceLoops', 2020), ('NMRExactTranslations', 2021), ('NMRSourceSurface', 2021), ('NMRChemicalShiftAnalysis', 2021), ('RamanTransitionIntensity', 2025), ('NMRChemicalShift', 2019)]:
 a=json.loads((w/f'{mod}{turn}_audit.json').read_text());assert a['status']=='PASS'and a['axiom_dependencies']==[],mod
 p=r/a['module'];assert hashlib.sha256(p.read_bytes()).hexdigest()==a['sha256'],mod
 hashes[a['module']]=a['sha256'];names += ['SFT.Chemistry.'+mod+'.'+n for n in a['declarations']]
assert len(names)==len(set(names))
(w/'fluorescence2027_full_audit_report.json').write_text(json.dumps(dict(status='PASS',source_sha256=hashes,declarations=names,axiom_dependencies=[]),indent=2)+'\n');print('PASS',len(hashes),'modules',len(names),'declarations')
