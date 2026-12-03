from pathlib import Path
import json,re,hashlib,datetime,shutil,fcntl
w=Path('work');r=w/'turn1064_recovery';lock=open(w/'entry_registration.lock','w');fcntl.flock(lock,fcntl.LOCK_EX);H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();now=datetime.datetime.now(datetime.timezone.utc).isoformat();cid='SFT-CHEM-CANONICAL-MOLECULAR-GRAPH-ENCODING-001'
audit=json.load(open(w/'graph2060_component_audit.json'));a=json.load(open(w/'MolecularGraphFiniteWord2061_audit.json'));assert a['axiom_dependencies']==[];log=(w/'MolecularGraphFiniteWord2061_axioms.log').read_text()
for n in a['declarations']:
 full='SFT.Chemistry.MolecularGraphFiniteWord.'+n;assert "'"+full+"' does not depend on any axioms" in log;audit['declarations'].append(full)
audit['source_sha256'][a['module']]=a['sha256'];audit['total']=363;audit['scope']='Current complete source-bound graph entry components';audit['latest_added_over_previous']=5
assert len(audit['declarations'])==len(set(audit['declarations']))==363
for p,h in audit['source_sha256'].items():assert H(r/p)==h,p
(w/'graph2061_full_audit_report.json').write_text(json.dumps(audit,indent=2)+'\n')
reports=['graph2051_cases_report.json','graph2052_analysis_report.json','graph2053_runtime_report.json','graph2053_prefix_report.json','graph2054_custody_report.json','graph2054_program_report.json','graph2054_native_independent_report.json','graph2061_full_audit_report.json']
for n in reports:assert json.load(open(w/n))['status']=='PASS',n
assert json.load(open(w/'graph2054_program_output.json'))==json.load(open(w/'graph1312_original_program.json'))
ind=json.load(open(w/'graph2054_native_independent_report.json'));assert len(ind['cases'])==4 and all(x['result']['passed']==(x['case']=='original')for x in ind['cases'])
assert json.load(open(w/'graph2054_custody_report.json'))['original_full_validator_replay_passed']==False
for report in reports:
 for rel,h in json.load(open(w/report)).get('source_sha256',{}).items():assert H(r/rel)==h
c=json.load(open(r/'COVERAGE.json'));by={x['claim_id']:x for x in c['claims']};x=by[cid];s=json.load(open(r/'CONTINUATION_STATE.json'));assert x['lean_status']=='in_progress' and s['scientific_cursor']['next']==cid;assert all(by[d]['lean_status']=='complete'for d in x['v3_registration']['dependencies']);old=c['summary'].copy();assert old['fully_reconstructed_claims']==1378
receipt='verification/TURN2061_MOLECULAR_GRAPH_COMPLETION.json';dest=r/'verification/TURN2061_GRAPH_COMPLETION';dest.mkdir(exist_ok=True)
for pat in ['MolecularGraphFiniteWord*2061*','graph2061_*','build_graph2061_word.py']:
 for p in w.glob(pat):
  if p.is_file()and p.suffix in ['.json','.log','.lean','.py']:shutil.copyfile(p,dest/p.name)
for n in reports:shutil.copyfile(w/n,dest/n)
scopes={}
for rel in audit['source_sha256']:
 mod=Path(rel).stem
 src='sft/chemistry/computational_chemistry_laws_v1.py:ExactAtom,ExactBond,MolecularGraph,_refined_cells,canonical_graph_code'
 if mod.endswith('Grammar')or mod.endswith('Evidence'):src='sft/chemistry/computational_chemistry_laws_v1.py:LAW_ROWS[001];sft/chemistry/computational_chemistry_batch_v1.py;generated_observational_law.py'
 if mod.endswith('Analysis')or mod.endswith('Validation'):src='sft/chemistry/computational_chemistry_validation_v1.py:exact_analysis,validate'
 if mod.endswith('Experiment'):src='sft/chemistry/computational_chemistry_batch_v1.py;generated_law.py:prediction_program_document;generated_observational_law.py'
 scopes[rel]=src
oldNames=set(re.findall(r'^#print axioms (\S+)',(r/'Audit.lean').read_text(),re.M));newNames=[];corr=json.load(open(r/'reference/CORRESPONDENCE.json'));existingModules={row.get('lean_module')for row in corr['modules']};newAuditNames=[n for n in audit['declarations']if '/'.join(n.split('.')[:-1])+'.lean' not in existingModules];corr['modules']=[row for row in corr['modules']if row.get('v3_claim')!=cid]
for rel,src in scopes.items():
 names=['.'.join(rel[:-5].split('/'))+'.'+n for n in re.findall(r'^theorem (\w+)',(r/rel).read_text(),re.M)];assert all(n in audit['declarations']for n in names);newNames += [n for n in names if n not in oldNames]
 corr['modules'].append(dict(lean_module=rel,v3_claim=cid,source_path=src,lean_source_sha256=audit['source_sha256'][rel],domain='Exact source component; finite-domain returned-trace canonical-word theorem and full native operational evidence in completion receipt.',remaining=[],completion_evidence=receipt))
 imp='import '+rel[:-5].replace('/','.')
 if imp not in (r/'SFT.lean').read_text().splitlines():
  with(r/'SFT.lean').open('a')as f:f.write('\n'+imp+'\n')
with(r/'Audit.lean').open('a')as f:f.write(''.join('#print axioms '+n+'\n'for n in newNames))
record=dict(status='complete',registered_at=now,claim_id=cid,source_commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1',source_component_correspondence=scopes,lean_source_sha256=audit['source_sha256'],dependencies={d:'complete'for d in x['v3_registration']['dependencies']},candidate_rows=256,original_target_rows=8,paired_records=12,source_prefix_artifacts=59,source_prefix_bytes=444644830,native_refinement_cases=162,constructor_cases=205,empirical_component_fields=12,axiom_dependencies=[],audited_declarations=audit['declarations'],added_registered_theorems=newNames,remaining=[],checks={n:H(w/n)for n in reports},original_full_empirical_replay_passed=False,source_runtime_exception='TargetVault.__init__: __init__() takes 1 positional argument but 6 were given',source_runtime_behavior='Original exception retained; original downstream statements compared separately, not reported as successful complete empirical replay.',kernel_scope='Original candidate enumeration/order/minimum, native carrier fields, finite-domain original refinement trace and returned canonical-word correspondence; no claim of universal termination from finite tests or new iteration bound.',native_runtime_scope='Unbounded original loop translation; retained162source-output comparisons with source cells computed natively.')
(r/receipt).write_text(json.dumps(record,indent=2)+'\n');x.update(lean_status='complete',lean_modules=list(audit['source_sha256']),remaining=[],completion_evidence=receipt,source_translation='Complete source-bound translation registered with363audited empty-axiom declarations; finite-domain returned canonical-word theorem connected to actual enumeration and original controls/empirical behavior.',verified_scope=record['kernel_scope']);x['component_verification'].update(audit='verification/TURN2061_GRAPH_COMPLETION/graph2061_full_audit_report.json',empty_axiom_declarations=363,entry_complete=True)
c['summary'].update(fully_reconstructed_claims=1379,in_progress=sum(z['lean_status']=='in_progress'for z in c['claims']),pending=sum(z['lean_status']=='pending'for z in c['claims']),axiom_free_exported_results=old['axiom_free_exported_results']+len(newNames),axiom_free_audited_definitions_and_theorems=old['axiom_free_audited_definitions_and_theorems']+len(newAuditNames));c['updated_at']=now;(r/'COVERAGE.json').write_text(json.dumps(c,indent=2)+'\n');corr['audited_theorems']=sorted(set(corr['audited_theorems'])|set(newNames));(r/'reference/CORRESPONDENCE.json').write_text(json.dumps(corr,indent=2)+'\n')
oldCandidates=int(re.search(r'([0-9,]+) candidate records matched',(r/'README.md').read_text()).group(1).replace(',',''))
for fn in ['README.md','ZENODO_PAPER_DRAFT.txt','docs/assets/sft-banner.svg']:
 p=r/fn;t=p.read_text()
 for a,b in [('1,378 / 2,781','1,379 / 2,781'),('1378 / 2,781','1379 / 2,781'),('1,378 entries complete','1,379 entries complete'),('1,378 completed entries','1,379 completed entries'),('1378 entries complete','1379 entries complete'),('1378 completed entries','1379 completed entries'),('1378 V3 entries verified','1379 V3 entries verified'),('1378 model entries complete','1379 model entries complete'),('1378 completed source entries','1379 completed source entries'),('1,403 entries remain unfinished.','1,402 entries remain unfinished.'),(f'{old["axiom_free_exported_results"]:,}',f'{c["summary"]["axiom_free_exported_results"]:,}'),(f'{old["axiom_free_audited_definitions_and_theorems"]:,}',f'{c["summary"]["axiom_free_audited_definitions_and_theorems"]:,}'),(f'{oldCandidates:,} candidate records matched',f'{oldCandidates+256:,} candidate records matched')]:t=t.replace(a,b)
 if fn=='README.md':t=re.sub(r'\[latest completion evidence\]\([^)]*\)','[latest completion evidence]('+receipt+')',t)
 p.write_text(t)
nextId=next(y['claim_id']for y in c['claims']if y['lean_status']!='complete'and all(by[d]['lean_status']=='complete'for d in y['v3_registration']['dependencies']))
s['graph2061']={'status':'complete','receipt':receipt,'declarations':363,'new_declarations':5,'remaining':[],'live_jobs':[]};s['scientific_cursor'].update(completed=cid,next=nextId,next_milestone=1500,action='Continue '+nextId+' from actual original source and retained proofs.');s['authorized_action']='1379complete. Canonical molecular graph001registered with exact original source behavior,363empty-axiom declarations and final finite-domain returned canonical-word theorem. Continue '+nextId+' in dependency order toward1500; reuse existing canonical/graph proofs and native records. Preserve bounded processes; update counts/paper/timeline/GitHub. Pause at1500 fullreviewpackage.';(r/'CONTINUATION_STATE.json').write_text(json.dumps(s,indent=2)+'\n')
print(json.dumps(dict(summary=c['summary'],next=nextId,added_theorems=len(newNames),added_audited=len(newAuditNames))))
