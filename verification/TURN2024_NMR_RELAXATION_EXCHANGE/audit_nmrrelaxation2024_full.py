from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery';names=[];hashes={}
for mod,turn in [('NMRRelaxationExchange', 2024), ('NMRRelaxationExchangeGrammar', 2024), ('NMRRelaxationExchangeEvidence', 2024), ('NMRRelaxationExchangeAnalysis', 2024), ('NMRRelaxationExchangeExperiment', 2024), ('NMRRelaxationExchangeValidation', 2024), ('NMRSourceLoops', 2020), ('NMRExactTranslations', 2021), ('NMRSourceSurface', 2021), ('NMRChemicalShiftAnalysis', 2021), ('NMRSpinCouplingAnalysis', 2023)]:
 a=json.loads((w/f'{mod}{turn}_audit.json').read_text());assert a['status']=='PASS'and a['axiom_dependencies']==[],mod
 p=r/a['module'];assert hashlib.sha256(p.read_bytes()).hexdigest()==a['sha256'],mod
 hashes[a['module']]=a['sha256'];names += ['SFT.Chemistry.'+mod+'.'+n for n in a['declarations']]
assert len(names)==len(set(names))
(w/'nmrrelaxation2024_full_audit_report.json').write_text(json.dumps(dict(status='PASS',source_sha256=hashes,declarations=names,axiom_dependencies=[]),indent=2)+'\n');print('PASS',len(hashes),'modules',len(names),'declarations')
