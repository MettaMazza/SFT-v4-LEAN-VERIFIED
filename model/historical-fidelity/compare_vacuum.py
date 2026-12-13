"""Compare recreated records with the pinned admissions, including every hash."""
import json,sys,hashlib,subprocess
from pathlib import Path as P

def digest(data):
 return 'sha256:'+hashlib.sha256(json.dumps(data,sort_keys=True,separators=(',',':')).encode()).hexdigest()

def expected_cases(engineering):
 outcomes={}
 for verdict,labels in [
  ('accept',['decimal cardinality','reverse decisions','wrong duplicate first','winner one',
             'winner nonempty string','loser empty array','loser zero','control one']),
  ('reject',['reverse census','empty decisions','empty controls','missing dependency','pending registration',
             'wrong cardinality','failed control','wrong control kind','extra winner','finite scope',
             'wrong duplicate last','loser nonempty string','control zero']),
  ('error',['null closure','null registration','missing survives'])]:
  outcomes.update(dict.fromkeys(labels,verdict))
 outcomes['wrong selector']='reject' if engineering else 'error'
 for field in ('minimality_passed','named_shape_uniqueness_passed'):
  for value in ('false','one'):
   outcomes[field+' '+value]='accept' if engineering else 'reject'
 return outcomes

def compare(rows,checks,work,get):
 if not __debug__:raise RuntimeError('Verification requires Python assertions')
 assert len(rows)==len(checks)==len(work)==3
 evidence={}
 for data,check in zip(rows,checks):
  k=check['id'];base='claims/'+k+'/'
  assert set(data)=={'candidate_census','elimination_receipt','controls'}
  for field,record in data.items():
   assert digest(record)==digest(get(base+field+'.json')),(k,field)
  c=get(base+'certificate.json');e=get(c['engine_receipt_path'])
  ident=e.pop('receipt_hash')
  assert digest(e)==ident==c['engine_receipt_hash']
  ext=check['external']
  assert check['seal']==ext['validated_seal_hash']==c['derivation_seal_hash']==e['derivation_seal_hash']
  assert digest(ext)==check['external_hash']==c['external_validation_hash']==e['external_validation_hash']
  assert ext['certificate_hash']==c['independent_certificate_hash']
  assert ext['implementation_hash']==c['independent_implementation_hash']
  expected=expected_cases(k=='SFT-ENG-VACUUM-RECURRENCE-CYCLE-PROTOCOL-003')
  assert check['cases']==expected,k
  expected_rejections=list(expected.values()).count('reject')
  assert ext['passed'] is True and check['adverses_rejected']==expected_rejections
  assert c['source_manifest_hash']==work[k]['source_hash']
  ids=[x['candidate_id'] for x in data['candidate_census']['candidates']]
  decisions=data['elimination_receipt']['decisions']
  assert len(ids)==len(set(ids))==256 and [x['candidate_id'] for x in decisions]==ids
  assert sum(x['survives'] for x in decisions)==1
  evidence[k]=dict(validation=check,receipt=ident,record_hashes={f:digest(v) for f,v in data.items()},candidates=len(ids),controls=len(data['controls']['controls']))
 assert set(evidence)==set(work)
 return evidence

if __name__=='__main__':
 h=P(__file__).resolve().parent
 p=json.loads((h/'provenance.json').read_text())
 def get(path):
  repo=h.parents[1]/'ernos-labs-sft-platform'
  return json.loads(subprocess.check_output(['git','-C',repo,'show',p['commit']+':'+path],stderr=subprocess.DEVNULL))
 def lines(path):return [json.loads(l) for l in P(path).read_text().splitlines()]
 evidence=compare(lines(sys.argv[1]),lines(sys.argv[2]),p['work'],get)
 (h/'vacuum-comparison-expanded.json').write_text(json.dumps(dict(commit=p['commit'],runtime='Lean 4 recreation. Validator identifiers and implementation hashes reproduce the historical record. No Python validator was executed.',claims=evidence),indent=2)+'\n')
 print('Matched three complete censuses, elimination records, control sets, derivation seals and external validation identities.')
