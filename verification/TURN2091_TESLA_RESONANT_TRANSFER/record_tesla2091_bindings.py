from pathlib import Path
import json,shutil,datetime
w=Path('work');r=w/'turn1064_recovery';e=r/'verification/TURN2091_TESLA_FINAL_EXECUTIONS';e.mkdir(exist_ok=True)
b=json.load(open(w/'tesla2091_predecessor_final_bindings.json'));assert b['status']=='PASS'
paths=[]
for pat in ['tesla20*_final_*.json','*tesla20*_final2091.py','tesla2091_predecessor*','rebind_tesla2091_predecessors.py']:
 for p in w.glob(pat):
  if p.is_file():shutil.copyfile(p,e/p.name);paths.append(str((e/p.name).relative_to(r)))
coverage=json.load(open(r/'COVERAGE.json'));by={x['claim_id']:x for x in coverage['claims']};corr=json.load(open(r/'reference/CORRESPONDENCE.json'))
for row in b['rows']:
 claim=by[row['claim_id']];rp=r/claim['completion_evidence'];record=json.load(open(rp));record['final_execution_binding']=dict(row,evidence='verification/TURN2091_TESLA_FINAL_EXECUTIONS/tesla2091_predecessor_final_bindings.json');rp.write_text(json.dumps(record,indent=2)+'\n');paths.append(claim['completion_evidence']);claim.setdefault('component_verification',{})['final_execution_binding']=record['final_execution_binding']
 for entry in corr['modules']:
  if entry.get('v3_claim')==row['claim_id']:entry['execution_file']=row['execution_file'];entry['final_source_manifest_hash']=row['manifest_hash']
(r/'COVERAGE.json').write_text(json.dumps(coverage,indent=2)+'\n');(r/'reference/CORRESPONDENCE.json').write_text(json.dumps(corr,indent=2)+'\n')
with(r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write('\nTesla 078–080 execution correspondence: the pinned certificates bind each entry through its claims/<claim_id>/execution_v2.py and sft/physics/tesla_resonance_family_execution_v2.py. Their complete native outputs match those source manifests, and generated/physics/tesla_resonance_family_validator_v2.py independently reconstructs candidate order and decisions. The mathematical derivations above are verified by their existing Lean modules. Evidence: verification/TURN2091_TESLA_FINAL_EXECUTIONS; chronological reference: TIMELINE.txt, TURN2091.\n')
with(r/'TIMELINE.txt').open('a')as f:f.write('\nTURN2091 final execution binding correction — '+datetime.datetime.now(datetime.timezone.utc).isoformat()+'\nDuring081 preparation the v1family dependency MECH-ENERGY had no package. Traced the actual pinned081 certificate to execution_v3, dependency-corrected law_v2 and dedicatedvalidator; V3alreadyprovides WORK-ENERGY. No missingderivationorblockclaim. This exposed my earlier use of execution.py for078–080 instead of certificate-bound execution_v2. Readallthreeactualcertificatepaths, preservedpassedcore/grammarproofs and reusedcompilednativeexecutables. Reboundeachfinalmanifest, comparedcompletefreshnativeoutputs toactualoriginalprogram andranv2independentvalidator withthreeadverses. AllthreePASS. Updatedcompletionevidence/sourcecorrespondencewithoutchangingcounts, scientificmodelorproofs.\n')
p=r/'AGENTS.md'
with p.open('a')as f:f.write('\nCertificate-bound execution selection: before translating an entry execution, read its pinned V3 certificate execution_file and follow that file’s imports. Do not assume execution.py or a family v1 file is the admitted execution. Preserve existing mathematical proofs when a later execution only changes dependency identities, manifest binding or validator interface; compare the final native execution directly.\n')
paths+=['AGENTS.md'];(w/'tesla2091_binding_paths.json').write_text(json.dumps(list(dict.fromkeys(paths)),indent=2));print('Recorded final execution bindings for three entries; count unchanged')
