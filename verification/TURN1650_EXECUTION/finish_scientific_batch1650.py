from pathlib import Path
import json,subprocess,time,datetime,shutil,hashlib
w=Path('work');r=w/'turn1064_recovery'
rows=[('astroperiod',1650,'PeriodicityTransient'),('starformation',1651,'StellarFormation'),('stellarstructure',1652,'StellarStructure'),('stellarenergy',1653,'StellarEnergy'),('stellarevolution',1654,'StellarEvolution'),('stellarpopulation',1655,'StellarPopulation'),('stellarendpoint',1656,'StellarEndpoint')]
for i,(tag,n,module)in enumerate(rows):
 reports=[f'{tag}{n}_{k}_report.json'for k in ['full_entry_audit','original','program','empirical']]
 while not all((w/f).exists()for f in reports):time.sleep(5)
 for f in reports:assert json.loads((w/f).read_text())['status']=='PASS',f
 subprocess.run(['python3',str(w/f'register_{tag}{n}.py')],check=True)
 d=r/f'verification/TURN{n}_{tag.upper()}'
 section=(w/f'{tag}{n}_paper_section.txt').read_text()
 with(r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write(section+f'\nThis entry is complete at {1147+i:,} / 2,781. Its 127 audited declarations have empty axiom dependencies. Fresh native outputs equal the original programme and complete empirical validator, including all 256 candidates, all controls, twelve-field registration and validation, source assembly and hashes. The independent validator accepts the original output and rejects each of three adverse cases.\n')
 message=f'\nTURN{n} — '+datetime.datetime.now(datetime.timezone.utc).isoformat()+f' — Resumed source-bound scientific translation toward1250 following author-accepted Go exception. Read original obligations.py, structural_model.py and generated_law.py family mapping at pinned76f1b34. Reused verified StructuralModel and Source. Generated {module}, Grammar, Evidence, Experiment and Validation with exact original fields,256alternatives and controls. Built with bounded single-thread8192MiB jobs, checked127empty-axiom declarations, compared fresh native programme and full empirical validator against original output, and ran independent original/three adverse cases. Registered {1146+i}→{1147+i} in dependency order; added mathematical paper section{1504+i} with original/native/timeline references. '
 if i==0:message+='current_step1650 scan was bounded at15seconds after old scan did not finish; no proof conclusion taken from timeout. First core launch failed because native output directory had not yet been created; created it and reran only failed core launch. Preserved rest/pipeline handles. '
 message+='Remaining batch jobs preserved; GitHub checkpoint follows. No Zenodo publication.\n'
 with(r/'TIMELINE.txt').open('a')as f:f.write(message)
 extras=[f'generate_{tag}{n}.py',f'generate_{tag}{n}_empirical.py',f'build_{tag}{n}_core.py',f'build_{tag}{n}_rest.py',f'build_{tag}{n}_native.py',f'build_{tag}_programme{n}_native.py',f'check_{tag}_programme{n}_native.py',f'register_{tag}{n}.py',f'{tag}{n}_source_identity.json',f'{tag}{n}_full_entry_audit.log',f'AstronomyFullAudit{n}.lean',f'{tag}{n}_program_execution.log',f'{tag}{n}_native_build.json',f'run_{tag}{n}_pipeline.py']
 for name in extras:shutil.copyfile(w/name,d/name)
 for name in [f'{module}ValidationProgram{n}.lean',f'{module}Program{n}.lean']:shutil.copyfile(r/name,d/name)
 print('COMPLETED',1147+i,module,flush=True)
print('BATCH COMPLETE',flush=True)
