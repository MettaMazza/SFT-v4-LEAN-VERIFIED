"""Trace frozen row evidence into the two aggregate receipts without executing V3."""
import ast,io,json,re,zipfile
from pathlib import Path as P
from versions import canonical,digest,check_receipt,check_empirical
here=P(__file__).resolve().parent
root=here.parents[1]
saved=root/'verification'
review=here.parent/'adverse-review'
source='experiments/external_sources/physics/snapshots/physics-grand-lock-empirical-reconciliation-record.json'
formal='SFT-PHYS-GRAND-LOCK-TERMINAL-075'
empirical='SFT-PHYS-VALIDATION-GRAND-LOCK-076'
key='unfavorable_or_scope_boundary_ids'
legacy='legacy_empirical_materialization_without_separate_measurement_receipt'
output=saved/'TURN_1132_grandlockobservation1064_empirical_output.json'
original=saved/'TURN_1132_grandlockobservation1064_original_empirical.json'
completion=saved/'TURN_1132_GRAND_LOCK_OBSERVATION_COMPLETION.json'
paths=['tools/build_physics_grand_lock_input.py','tools/build_physics_grand_lock_empirical_input.py',
       'sft/physics/grand_lock_terminal_law_v1.py','sft/physics/grand_lock_empirical_v1.py',
       'sft/physics/grand_lock_empirical_validation_v1.py','generated/physics/grand_lock_terminal_validator_v1.py',
       'generated/physics/grand_lock_empirical_validator_v1.py']
modules=['GrandLockObservationAnalysis','GrandLockObservationBaseValidation','GrandLockObservationValidation']
def evidence():
 recovered=[here/'frozen-outputs'/(k+'.json') for k in load((here/'reconciliation.json').read_bytes())['legacy_ids']]
 return [*recovered,output,original,completion,review/'Check.lean',review/'check.log',*[root/'SFT/Physics'/(m+'.lean') for m in modules]]
def unique(pairs):
 d=dict(pairs)
 if len(d)!=len(pairs):raise ValueError('duplicate JSON key')
 return d
def load(b):return json.loads(b,object_pairs_hook=unique)
def build(raw,versions):
 if not __debug__:raise RuntimeError('Receipt verification requires assertions')
 read=lambda p:load(raw(p))
 code=[raw(p).decode() for p in paths]
 assert 'receipt identity mismatch' in code[0] and 'unfavorable_ids.append(claim_id)' in code[0]
 assert 'frozen["unfavorable_or_scope_boundary_ids"]' in code[1]
 assert all('["unfavorable_or_scope_boundary_count"] > 0' in code[i] for i in [2,5])
 for i in [3,6]:
  assert 'len(adverse) == len(set(adverse)) == 14 and set(adverse).issubset(set(record["physics_claim_ids"]))' in code[i]
 assert 'digest(source_path) == SOURCE_HASH' in code[6]
 assert 'measurement_receipt_hash=sha256_identity(payload)' in code[4]
 [node]=[x.value for x in ast.walk(ast.parse(code[4])) if isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='payload' for t in x.targets)]
 assert isinstance(node,ast.Dict)
 frozen=read(source)
 prebytes=raw(frozen['prelock_input_path'])
 assert digest(prebytes)==frozen['prelock_input_sha256']
 pre=load(prebytes);rows=pre['physics_claims']
 chosen=[r['claim_id'] for r in rows if r['unfavorable_or_scope_boundary_retained']]
 assert chosen==pre[key]==frozen[key] and len(chosen)==pre['unfavorable_or_scope_boundary_count']==14
 assert [r['claim_id'] for r in rows]==pre['physics_claim_ids']==frozen['physics_claim_ids']
 assert [r for r in rows if r['empirical']]==frozen['empirical_claims']
 archive=raw(versions['archive'])
 assert digest(archive)==versions['archive_sha256']
 trace=[];missing=[]
 with zipfile.ZipFile(io.BytesIO(archive)) as old:
  for row in rows:
   k=row['claim_id'];v=versions['claims'][k]
   cert=read(row['certificate_path']);b=raw(row['receipt_path']);receipt=load(b)
   assert digest(b)==row['receipt_file_sha256']
   check_receipt(k,cert,receipt,row['receipt_hash'])
   assert receipt['model_admitted'] and 'unfavorable_or_scope_boundary_retained' not in receipt
   for name in ['external_validation_hash','empirical_validation_hash']:
    assert receipt.get(name)==row.get(name)
   item=dict(id=k,selected=k in chosen,empirical=row['empirical'],frozen_receipt=row['receipt_hash'],
             receipt_path=row['receipt_path'],certificate_path=row['certificate_path'],admitted=receipt['model_admitted'])
   if row['empirical']:
    path='claims/'+k+'/empirical_validation.json'
    archived='registry_certificate' in v
    data=load(old.read(path) if archived else raw(path))
    check_empirical(k,data,receipt)
    assert data['measurements']==v['measurements'] and data['passed'] is v['validator_passed']
    h=data['measurement_receipt_hash']
    assert re.fullmatch('sha256:[0-9a-f]{64}',h)
    assert cert.get('measurement_receipt_hash')==row['measurement_receipt_hash']
    if 'measurement_receipt_hash' not in cert:
     assert archived and old.read(path)==(here/'frozen-outputs'/(k+'.json')).read_bytes()
     missing.append(k)
    else:assert h==cert['measurement_receipt_hash']
    item.update(empirical_path=path,from_pre_readmission_archive=archived,
                empirical_validation_hash=receipt['empirical_validation_hash'],validator_passed=data['passed'],
                certificate_has_measurement_hash='measurement_receipt_hash' in cert,
                output_measurement_hash=h,measurement_lines=len(data['measurements']))
   trace.append(item)
 assert set(missing)==set(frozen[legacy]) and len(missing)==len(frozen[legacy])==6
 aggregate={}
 for k in [formal,empirical]:
  cert=read('claims/'+k+'/certificate.json');receipt=read(cert['engine_receipt_path'])
  check_receipt(k,cert,receipt,cert['engine_receipt_hash'])
  assert receipt['model_admitted']
  aggregate[k]=dict(path=cert['engine_receipt_path'],receipt=receipt['receipt_hash'])
 f=frozen['formal_grand_lock']
 assert f['claim_id']==formal and f['receipt_path']==aggregate[formal]['path'] and f['receipt_hash']==aggregate[formal]['receipt']
 assert digest(raw(f['receipt_path']))==f['receipt_file_sha256']
 data=read('claims/'+empirical+'/empirical_validation.json')
 check_empirical(empirical,data,receipt)
 assert data.pop('claim_id')==empirical and data==load(output.read_bytes())==load(original.read_bytes())
 assert data['passed'] and data['data_source_ids']==frozen['unique_external_source_ids']
 report=load(completion.read_bytes())
 for m in modules:
  p='SFT/Physics/'+m+'.lean'
  assert digest((root/p).read_bytes())=='sha256:'+report['lean_source_sha256'][p]
 lines=(review/'check.log').read_text().splitlines()
 def logged(prefix):
  [s]=[l[len(prefix):] for l in lines if l.startswith(prefix)]
  return load(s)
 checks=logged('original ')
 assert len(checks)==8 and all(x is True for x in checks.values())
 assert logged('replace all fourteen ')==checks and logged('invalid nonempty hash ')==checks
 for prefix in ['remove first ','duplicate ']:
  assert logged(prefix)==dict(checks,adverse_scope_vector_exact=False)
 payload=dict(sealed=data['validated_seal_hash'],source=digest(raw(source)),certificate=checks,
              controls=[True]*4,empirical_claim_ids=[r['claim_id'] for r in frozen['empirical_claims']],
              external_source_ids=frozen['unique_external_source_ids'],adverse_ids=chosen,legacy_ids=frozen[legacy])
 assert list(payload)==[ast.literal_eval(k) for k in node.keys]
 h=digest(canonical(payload))
 assert h==data['measurement_receipt_hash']==cert['measurement_receipt_hash']
 # Change the ID list alone in a copy of the hash payload. This is not an admitted receipt.
 rev=digest(canonical(dict(payload,adverse_ids=chosen[::-1])))
 other=[r['id'] for r in trace if not r['selected']][:14]
 replaced=digest(canonical(dict(payload,adverse_ids=other)))
 assert len({h,rev,replaced})==3
 groups=[]
 for selected in [True,False]:
  subset=[r for r in trace if r['selected']==selected]
  tested=[r for r in subset if r['empirical']]
  groups.append(dict(selected=selected,rows=len(subset),admitted=sum(r['admitted'] for r in subset),
    empirical=len(tested),passed=sum(r['validator_passed'] for r in tested),
    certificate_hash_absent=sum(not r['certificate_has_measurement_hash'] for r in tested)))
 return dict(source=source,source_hash=digest(raw(source)),archive=versions['archive'],archive_hash=versions['archive_sha256'],
             aggregates=aggregate,measurement_payload=payload,measurement_receipt_hash=h,
             diagnostic_only=dict(reversed_ids_hash=rev,replacement_ids_hash=replaced),
             groups=groups,legacy_ids=missing,rows=trace)
def verify(raw,versions):
 result=build(raw,versions)
 assert result==load((here/'reconciliation.json').read_bytes())
 import selection_binding
 selection_binding.verify(raw,result)
 print('Reconstructed aggregate measurement receipt and all upstream row links.',result['groups'],flush=True)
def replay(raw,lean,tmp):
 g=load(raw(source));folder=tmp/'authority';folder.mkdir()
 paths=[g['prelock_input_path'],g['formal_grand_lock']['receipt_path']]
 for path in paths:
  dest=folder/path
  assert dest.resolve().is_relative_to(folder.resolve())
  dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(raw(path))
 p=folder/'original.json';p.write_bytes(raw(source))
 if lean('--run',review/'Check.lean',p)!=(review/'check.log').read_bytes():raise ValueError('historical inner checks changed')
 g[key].reverse()
 (folder/'reversed.json').write_bytes(canonical(g))
 expected=load(output.read_bytes());iso=expected['isolation_certificate']
 out=lean('--run',here/'BoundReconciliation.lean',folder,*paths,expected['validated_seal_hash'],iso['host_platform'],iso['python_implementation'])
 first,reason,diagnostic,*cases=out.decode().splitlines()
 import selection_binding
 selection_binding.compare(cases)
 assert load(first)==expected and reason=='Grand Lock empirical source changed'
 mixed=load(diagnostic)
 print('Separate-input diagnostic only',mixed,flush=True)
 assert mixed==dict(diagnostic_only=True,passed=True,measurement_receipt_hash=load((here/'reconciliation.json').read_bytes())['diagnostic_only']['reversed_ids_hash'])
