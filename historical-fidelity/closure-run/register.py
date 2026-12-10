from pathlib import Path as P
import json,hashlib,datetime,re,shutil,os
d=P(__file__).resolve().parent;h=d.parent;os.chdir(h.parent)
read=lambda p:json.loads(P(p).read_bytes())
sha=lambda p:hashlib.sha256(P(p).read_bytes()).hexdigest()
dump=lambda x:json.dumps(x,indent=2)+'\n'
now=datetime.datetime.now(datetime.timezone.utc).isoformat()
c=read('COVERAGE.json');s=read('CONTINUATION_STATE.json');m=read('reference/CORRESPONDENCE.json')
by={r['claim_id']:r for r in c['claims']};assert c['summary']['fully_reconstructed_claims']==1483
extra=read(h/'vacuum-comparison-expanded.json')['claims']
targets=read(h/'closure-evidence/evidence.json')
audit=set(m['audited_theorems']);before=set(audit);changes={};registered=[]
def stage(p,text):
 p=P(p);assert p not in changes;changes[p]=text
logs=[]
for f in d.glob('audit-*.json'):
 x=read(f);p=f.with_suffix('.log');assert x['exit']==0 and x['log']==sha(p)
 for n in x['names']:
  line="'"+n+"' does not depend on any axioms";assert line in p.read_text().splitlines();logs.append(line)
assert len(logs)==256 and {l.split("'")[1] for l in logs}=={r['name'] for r in targets['queries']}
stage('historical-fidelity/closure-run/verified.axioms','\n'.join(sorted(logs))+'\n')
for z in targets['recurrence']:
 k=z['id'];r=by[k];e=next(t for t in read(h/'recurrence-evidence.json') if t['claim']==k)
 v=read(z['receipt']);q=extra[k];t=q['validation'];deps=r['v3_registration']['dependencies']
 assert r['lean_status']=='pending' and all(by[n]['lean_status']=='complete' for n in deps)
 assert t['seal']==v['seal']==e['seal'] and q['receipt']==e['receipt'] and t['external']['passed'] and len(t['cases'])==29
 assert all(sha(f)==a for f,a in v['files'].items())
 modules={f:a for f,a in v['files'].items() if f.startswith('SFT/')}
 names=[l.split("'")[1] for l in P(z['log']).read_text().splitlines()]
 assert len(names)==47 and not audit.intersection(names) and sha(z['log'])==z['log_hash']
 audit.update(names)
 receipt='verification/'+k+'_RECURRENCE_COMPLETION.json'
 assert not P(receipt).exists()
 scope='Exact recurrence derivation, all 256 ordered candidates, four original controls, the admitted seal and independent validation receipt. The expanded Lean reader matched 29 case outcomes. The executed statement is preserved separately from the registration wording.'
 paths=e['wrapper']+'; '+e['execution']
 for f,a in modules.items():
  assert not any(i.get('lean_module')==f for i in m['modules'])
  m['modules'].append(dict(lean_module=f,v3_claim=k,source_path=paths,lean_source_sha256=a,domain=scope,remaining=[],completion_evidence=receipt))
 checks={str(P(f)):sha(f) for f in [z['receipt'],z['log'],'historical-fidelity/recurrence-evidence.json','historical-fidelity/vacuum-comparison-expanded.json','historical-fidelity/VacuumValidation.lean','historical-fidelity/FastHash.lean','historical-fidelity/closure-run/reader.jsonl','historical-fidelity/closure-run/rows.jsonl']}
 record=dict(status='complete',registered_at=now,claim_id=k,source_commit=v['commit'],source_component_correspondence=dict.fromkeys(modules,paths),lean_source_sha256=modules,dependencies=dict.fromkeys(deps,'complete'),candidate_rows=256,axiom_dependencies=[],audited_declarations=names,added_registered_theorems=names,remaining=[],checks=checks,original_independent_validation_passed=True,kernel_scope=scope,source_binding=e,expanded_reader=t)
 stage(receipt,dump(record));registered.append(receipt)
 r.update(lean_status='complete',remaining=[],lean_modules=list(modules),completion_evidence=receipt,source_translation=scope,verified_scope=scope,artifact_runtime_parity='PASS. Original seals, decisions, controls and validation identities matched.',component_verification=dict(audit=z['log'],empty_axiom_declarations=47,entry_complete=True,original_independent_validation_passed=True))
assert len(audit-before)==141
m['audited_theorems']=sorted(audit)
c['summary'].update(fully_reconstructed_claims=1486,pending=1295,axiom_free_exported_results=84194,axiom_free_audited_definitions_and_theorems=201144)
assert sum(r['lean_status']=='complete' for r in by.values())==1486
c['updated_at']=now
s['recurrence_closure']=dict(registered_at=now,receipts=registered,extra_audit='historical-fidelity/closure-run/verified.axioms',expanded_cases=87,completed_queries=256)
s['authorized_action']='1486 complete. Recurrence registrations and the requested review checks are closed. Preserve the existing scientific cursor until separately authorized.'
s['recorded_at']=now
stage('reference/CORRESPONDENCE.json',dump(m));stage('CONTINUATION_STATE.json',dump(s));stage('COVERAGE.json',dump(c))
stage('TIMELINE.txt',P('TIMELINE.txt').read_text()+'\n'+now+' Registered three recurrence entries in dependency order. 1,486 of 2,781 complete. Preserved 141 prior reports, matched 87 expanded cases and obtained 256 supplementary named reports. See historical-fidelity/closure-run/Report.html.\n')
p=P('README.md');b=p.read_text()
for a,t in [('1,483 / 2,781','1,486 / 2,781'),('1483 / 2,781','1486 / 2,781'),('1,298 entries remain unfinished','1,295 entries remain unfinished'),('84,053','84,194'),('201,003','201,144'),('567,638 candidate records matched','568,406 candidate records matched'),('1345 model entries complete','1486 model entries complete'),('532,310 / 532,310** across 1345 completed source entries','568,406** across 1486 completed source entries'),('verification/TURN2172_ADVERSE_OUT_OF_BOUND_VECTOR_COMPLETION.json)','historical-fidelity/closure-run/Report.html)')]:b=b.replace(a,t)
stage(p,b)
p=P('docs/assets/sft-banner.svg');b=p.read_text();assert b.count('1,483 / 2,781')==1;stage(p,b.replace('1,483 / 2,781','1,486 / 2,781'))
p=P('ZENODO_PAPER_DRAFT.txt');b=p.read_text().replace('Current native verification: 1,483 entries complete.','Current native verification: 1,486 entries complete. The three recurrence registrations retain their original seals. The expanded reader matched 87 cases. The separate review returned empty axiom lists for 256 named declarations. See historical-fidelity/closure-run/Report.html.');stage(p,b)
for p,text in changes.items():
 if p.exists():
  backup=d/'before'/p;backup.parent.mkdir(parents=True,exist_ok=True);assert not backup.exists();shutil.copyfile(p,backup)
 tmp=p.with_name(p.name+'.closure-stage');tmp.write_text(text)
for p in changes:os.replace(p.with_name(p.name+'.closure-stage'),p)
print(registered)
