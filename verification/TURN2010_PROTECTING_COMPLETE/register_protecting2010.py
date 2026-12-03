from pathlib import Path
import json,re,hashlib,datetime,fcntl
w=Path('work');r=w/'turn1064_recovery';cid='SFT-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015';now=datetime.datetime.now(datetime.timezone.utc).isoformat();H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
reports=['protecting2010_full_audit_report.json','protecting2010_program_report.json','protecting2010_independent_report.json','protecting2010_analysis_report.json','protecting2010_validation_report.json']
for f in reports:assert json.load(open(w/f))['status']=='PASS',f
audit=json.load(open(w/reports[0]));names=audit['declarations']
for rel,h in audit['source_sha256'].items():assert H(r/rel)==h
assert json.load(open(w/'protecting2010_validation_output.json'))==json.load(open(w/'protecting2010_validation_expected.json'))
assert json.load(open(w/'protecting2010_validation_output.json'))['passed']
independent=json.load(open(w/'protecting2010_independent_report.json'))['cases'];assert len(independent)==4
assert all(x['result']['passed']==(x['case']=='original') for x in independent)
assert json.load(open(w/'protecting2010_source_assembly_report.json'))['status']=='PASS'
lock=open(w/'entry_registration.lock','w');fcntl.flock(lock,fcntl.LOCK_EX)
c=json.load(open(r/'COVERAGE.json'));by={x['claim_id']:x for x in c['claims']};x=by[cid]
if x['lean_status']=='complete':
 print('Already registered; retained existing completion without duplicate count');raise SystemExit(0)
assert all(by[d]['lean_status']=='complete'for d in x['v3_registration']['dependencies']);old=c['summary'].copy();oldCount=old['fully_reconstructed_claims'];newCount=oldCount+1
state=json.load(open(r/'CONTINUATION_STATE.json'));assert state['scientific_cursor']['next']==cid, 'Preserve source order; current entry is not ProtectingGroup'
law='sft/chemistry/protecting_group_reversible_law_v1.py';val='sft/chemistry/protecting_group_reversible_validation_v1.py';batch='sft/chemistry/protecting_group_reversible_batch_v1.py'
scopeText={
'ProtectingGroup':'Exact FunctionalState carrier/family guards, structural protector absence, ordered five forced-cycle checks, five-field reversible cycle, original example and ten kernel-proved witnesses.',
'ProtectingGroupGrammar':'Eight original binary axes, complete256source-ordered candidates, exact elimination decisions, completeness and unique survivor.',
'ProtectingGroupEvidence':'Original registration, computed ten witnesses, full decisions, closure, four controls and unknown-ID behavior.',
'ProtectingGroupExperiment':'Five original target/source references, eight dimensions, ten witnesses, exact capability prediction, envelope, registration/spec guards and completeness certificate.',
'ProtectingGroupAnalysis':'Seven authority hashes, two complete IUPAC records, five original ordered feature checks, complete definition count and four-field summary, original omission rejection and retained empirical scope.',
'ProtectingGroupValidation':'Original capability execution, protected-tree audit, prediction seal, three-field nonce, isolation/custody/release, five comparisons, omission control, four messages and full twelve-field empirical report.'}
scopes={}
for rel in audit['source_sha256']:
 m=Path(rel).stem
 source=(batch if m in ['ProtectingGroupSource','ProtectingGroupExperiment'] else val if m in ['ProtectingGroupObservation','ProtectingGroupAnalysis','ProtectingGroupValidation'] else law);scope=scopeText[m]
 scopes[rel]=(source,scope)
receipt='verification/TURN2010_PROTECTING_COMPLETION.json';corr=json.load(open(r/'reference/CORRESPONDENCE.json'));corr['modules']=[z for z in corr['modules']if z.get('v3_claim')!=cid];oldNames=set(re.findall(r'^#print axioms (\S+)',(r/'Audit.lean').read_text(),re.M));newNames=[]
for rel,(source,scope)in scopes.items():
 s=(r/rel).read_text();ns=re.search(r'^namespace (\S+)',s,re.M)[1];ths=[ns+'.'+n for n in re.findall(r'^theorem (\w+)',s,re.M)];assert all(n in names for n in ths);newNames +=[n for n in ths if n not in oldNames]
 corr['modules'].append(dict(lean_module=rel,v3_claim=cid,source_path=source,lean_source_sha256=H(r/rel),domain=scope,remaining=[],completion_evidence=receipt))
 imp='import '+rel[:-5].replace('/','.')
 if imp not in(r/'SFT.lean').read_text().splitlines():
  with(r/'SFT.lean').open('a')as f:f.write('\n'+imp+'\n')
with(r/'Audit.lean').open('a')as f:f.write(''.join('#print axioms '+n+'\n'for n in newNames))
record=dict(status='complete',claim_id=cid,registered_at=now,source_commit=c['source_commit'],lean_source_sha256=audit['source_sha256'],audited_declarations=len(names),axiom_dependencies=[],kernel_witness_equality=audit['kernel_witness_equality'],source_component_correspondence={m:dict(source=p,component=t)for m,(p,t)in scopes.items()},dependencies={d:'complete'for d in x['v3_registration']['dependencies']},reports={f:H(w/f)for f in reports},full_empirical_replay_passed=True,remaining=[])
(r/receipt).write_text(json.dumps(record,indent=2)+'\n');x.update(lean_status='complete',remaining=[],completion_evidence=receipt,lean_modules=list(scopes),verified_scope='; '.join(scopeText.values()),artifact_runtime_parity='PASS complete256candidate programme, original independent validator and three adverse cases; all10kernel witnesses; full4field analysis/5checks and complete12field/four-message empirical report match pinnedV3; all audited declarations empty axioms.')
c['summary'].update(fully_reconstructed_claims=newCount,in_progress=sum(z['lean_status']=='in_progress'for z in c['claims']),pending=sum(z['lean_status']=='pending'for z in c['claims']),axiom_free_exported_results=old['axiom_free_exported_results']+len(newNames),axiom_free_audited_definitions_and_theorems=old['axiom_free_audited_definitions_and_theorems']+len(names));c['updated_at']=now;(r/'COVERAGE.json').write_text(json.dumps(c,indent=2)+'\n');corr['audited_theorems']=sorted(set(corr['audited_theorems'])|set(newNames));(r/'reference/CORRESPONDENCE.json').write_text(json.dumps(corr,indent=2)+'\n')
for fn in ['README.md','docs/assets/sft-banner.svg','ZENODO_PAPER_DRAFT.txt']:
 p=r/fn;s=p.read_text()
 if fn=='ZENODO_PAPER_DRAFT.txt':
  s=s.replace(f'Current native verification: {oldCount:,} entries complete.',f'Current native verification: {newCount:,} entries complete.')
 else:
  for a,b in [(f'{oldCount:,} / 2,781',f'{newCount:,} / 2,781'),(f'{oldCount} / 2,781',f'{newCount} / 2,781'),(f'{oldCount:,} entries complete',f'{newCount:,} entries complete'),(f'{2781-oldCount:,} entries remain unfinished.',f'{2781-newCount:,} entries remain unfinished.')]:s=s.replace(a,b)
  for key in ['axiom_free_exported_results','axiom_free_audited_definitions_and_theorems']:s=s.replace(f'{old[key]:,}',f'{c["summary"][key]:,}')
 if fn=='README.md':
  s=re.sub(r'\[latest completion evidence\]\([^)]*\)','[latest completion evidence]('+receipt+')',s)
  s=re.sub(r'([0-9,]+) candidate records matched',lambda m:f'{int(m[1].replace(",",""))+256:,} candidate records matched',s)
 p.write_text(s)
nextId=next(z['claim_id']for z in c['claims']if z['lean_status']!='complete'and all(by[d]['lean_status']=='complete'for d in z['v3_registration']['dependencies']))
s=json.load(open(r/'CONTINUATION_STATE.json'));s['scientific_cursor']={'completed':cid,'next':nextId,'next_milestone':1500,'action':'Continue '+nextId+' from pinned V3; ProtectingGroup complete. Preserve all current source-bound proof and output evidence.'};s['authorized_action']=f'{newCount} complete. Continue '+nextId+' in dependency order toward1500; bounded processes; update counts,paper,timeline,push; pause at1500 for review.';s['protecting2010']=record;(r/'CONTINUATION_STATE.json').write_text(json.dumps(s,indent=2)+'\n')
with(r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write(f'\nRegistered complete at {newCount:,} / 2,781. All original programme, independent-validator, analysis and empirical comparisons passed. Completion evidence: '+receipt+'; chronology TURN2010.\n')
with(r/'TIMELINE.txt').open('a')as f:f.write('\nTURN2010 '+now+f' — Registered Protecting Group015 after exact current-source current-source audit across6modules, complete256programme, original independent validator plus3adverse cases, full5target analysis and complete empirical comparison passed. Reused verified core and native outputs without rerunning. All actual prerequisite records complete and recorded cursor matches this entry. Updated completion{oldCount}→{newCount}, source correspondence, theorem imports/counts, README/banner numerator and complete mathematical paper section with source/Lean/timeline references. Next '+nextId+' toward1500.\n')
print('REGISTERED',newCount,'next',nextId)
