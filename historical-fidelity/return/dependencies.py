"""Check prerequisite records and pinned inputs without assigning a registry status."""
import argparse,ast,hashlib,json,os,subprocess as sp,sys,tempfile
from pathlib import Path as P
d=P(__file__).resolve().parent;h=d.parent;os.chdir(h.parent)
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--replay',action='store_true',help='Run the recreated Lean validators against both receipt generations')
args=parser.parse_args()
load=lambda p:json.loads(P(p).read_text())
sha=lambda b:hashlib.sha256(b).hexdigest()
v=load(h/'provenance.json');pin=v['commit']
coverage={r['claim_id']:r for r in load('COVERAGE.json')['claims']}
receipts={r['claim']:r for r in [load(p) for p in h.glob('Vacuum*.verified.json') if not p.name.startswith('._')]}
comparison=load(h/'vacuum-comparison.json')['claims']
g=sp.Popen(['git','-C','../ernos-labs-sft-platform','cat-file','--batch'],stdin=sp.PIPE,stdout=sp.PIPE,stderr=sp.DEVNULL)
def get(p,commit=pin):
 g.stdin.write((commit+':'+p+'\n').encode());g.stdin.flush()
 hdr=g.stdout.readline().split();assert hdr[1]==b'blob',p
 b=g.stdout.read(int(hdr[2]));assert g.stdout.read(1)==b'\n'
 return b
out={};parents={}
def identity_of(value):
 return 'sha256:'+sha(json.dumps(value,sort_keys=True,separators=(',',':')).encode())

def checked_receipt(name,path,expected):
 receipt=json.loads(get(path))
 identity=receipt.pop('receipt_hash')
 assert identity==expected==identity_of(receipt),name
 assert receipt['claim_id']==name and receipt['model_admitted'] is True,name
 return receipt

from parent_review import external_hash,independent_cases,replay

def lean(*args):
 env=dict(os.environ,LEAN_PATH=os.environ.get('LEAN_PATH','.lake/build/lib/lean'))
 return sp.check_output([sys.executable,h/'slot.py',*args],env=env)

def bind_saved_outputs(name,evidence,cert,admitted,registry):
 # These three registered rows also have another admitted receipt. Recover
 # the actual seal from the saved Lean records before identifying the version.
 _,turn,stem,_=P(evidence).stem.split('_')
 def artifact(kind,suffix):
  return P(f'verification/TURN_{turn}_{stem.lower()}_{kind}{turn}_{suffix}.json')
 program=artifact('program','output')
 validation=artifact('validation','output')
 independent=artifact('independent','report')
 payload=load(program)
 assert payload.pop('unknown_id')=='StopIteration'
 assert payload['registration']['claim_id']==name
 assert payload['registration']['source_hash']==cert['source_manifest_hash']
 seal=identity_of(dict(engine_id=admitted['engine_id'],**payload))
 assert seal==cert['derivation_seal_hash'],(name,seal)
 alternate='claims/'+name+'/certificate.source-manifest-readmission-2026-07-27.json'
 later=json.loads(get(alternate))
 assert later['claim_id']==name and later['engine_receipt_path']==coverage[name]['receipt_path']
 assert later['engine_receipt_hash']==coverage[name]['receipt_hash']
 for field in ('derivation_seal_hash','external_validation_hash','empirical_validation_hash'):
  assert later[field]==registry[field],(name,field)
 assert later['exact_result']==cert['exact_result']
 assert later['independent_certificate_hash']==cert['independent_certificate_hash']
 revised=dict(payload,registration=dict(payload['registration'],source_hash=later['source_manifest_hash']))
 revised_seal=identity_of(dict(engine_id=registry['engine_id'],**revised))
 assert revised_seal==later['derivation_seal_hash'],name
 earlier='780de3a7888d69c6d1c10678a174654f3dcc0a02'
 path='claims/'+name+'/empirical_validation.json'
 generations={}
 for commit,receipt in [(earlier,admitted),(pin,registry)]:
  record=json.loads(get(path,commit))
  assert record.pop('claim_id')==name
  assert record['validated_seal_hash']==receipt['derivation_seal_hash']
  assert identity_of(record)==receipt['empirical_validation_hash'],name
  generations[commit]=record
 old,current=generations[earlier],generations[pin]
 assert current==load(validation)
 assert old['measurements']==current['measurements'] and old['passed']==current['passed']
 changed=sorted(key for key in old.keys() | current.keys() if old.get(key)!=current.get(key))
 history=load(independent)
 spec,cases=independent_cases(name,payload,seal,get)
 assert set(cases)=={case['case'] for case in history}
 original=next(case['actual'] for case in history if case['case']=='original')
 assert original['passed'] is True
 assert identity_of(original['certificate'])==cert['independent_certificate_hash'],name
 return dict(reconstructed_derivation_seal=seal,derivation_matches='certificate_receipt',
             readmission_certificate=alternate,original_manifest=cert['source_manifest_hash'],
             readmission_manifest=later['source_manifest_hash'],changed_derivation_field='registration.source_hash',
             reconstructed_readmission_seal=revised_seal,identical_exact_result=True,
             saved_empirical_matches='registry',empirical_hash=identity_of(current),
             certificate_empirical_commit=earlier,changed_empirical_fields=changed,
             identical_measurements=True,identical_pass_result=True,
             reconstructed_external_hashes=[external_hash(c,original) for c in (cert,later)],
             replay={earlier:replay(turn,old,payload,cert,history,get,lean),
                     pin:replay(turn,current,revised,later,history,get,lean)} if args.replay else {},
             independent_certificate_hash=identity_of(original['certificate']),
             independent_test_seal_label=original['validated_seal_hash'],
             artifacts={str(p):sha(p.read_bytes()) for p in (program,validation,independent)})

def check_parent(name,row):
 evidence=row['completion_evidence']
 proof=load(evidence)
 assert proof['claim_id']==name and proof['status']=='complete' and proof['source_commit']==pin,name
 registration=get('claims/'+name+'/registration.json')
 assert sha(registration)==row['registration_sha256'] and json.loads(registration)==row['v3_registration'],name
 receipt=checked_receipt(name,row['receipt_path'],row['receipt_hash'])
 cert=json.loads(get('claims/'+name+'/certificate.json'))
 assert cert['claim_id']==name
 admitted=checked_receipt(name,cert['engine_receipt_path'],cert['engine_receipt_hash'])
 fields=('derivation_seal_hash','external_validation_hash','empirical_validation_hash')
 assert cert['derivation_seal_hash']==admitted['derivation_seal_hash'],name
 for field in fields:
  if field in cert:assert cert[field]==admitted[field],(name,field)
 modules={path:sha(P(path).read_bytes()) for path in row['lean_modules']}
 matched=[]
 for key,digest in proof.get('lean_source_sha256',{}).items():
  paths=[path for path in modules if path==key or P(path).stem==key]
  assert len(paths)==1 and modules[paths[0]]==digest,(name,key,paths)
  matched.append(paths[0])
 result=dict(evidence=evidence,sha256=sha(P(evidence).read_bytes()),receipt=row['receipt_path'],
             receipt_identity=row['receipt_hash'],registration_sha256=sha(registration),
             certificate_receipt=cert['engine_receipt_path'],certificate_identity=cert['engine_receipt_hash'],
             omitted_certificate_fields=[f for f in fields if f not in cert],
             differing_fields={f:dict(registry=receipt[f],certificate_receipt=admitted[f])
                               for f in fields if receipt[f]!=admitted[f]},
             current_modules=modules,matched_recorded_module_hashes=matched)
 if result['differing_fields']:
  assert sha(get(proof['source_path']))==proof['source_sha256'],name
  result['saved_output_binding']=bind_saved_outputs(name,evidence,cert,admitted,receipt)
 return result

for k,b in v['work'].items():
 r=receipts[k];assert r['commit']==pin and r['candidates']==256
 for path,digest in r['files'].items():assert sha(P(path).read_bytes())==digest,path
 cert=json.loads(get('claims/'+k+'/certificate.json'))
 assert cert['derivation_seal_hash']==r['seal']==comparison[k]['validation']['seal']
 assert cert['source_manifest_hash']==b['source_hash']
 for item in b['manifest']:assert 'sha256:'+sha(get(item['path']))==item['content_hash'],item['path']
 assert json.loads(get('claims/'+k+'/registration.json'))['dependencies']==b['dependencies']
 pending=[]
 for name in b['dependencies']:
  row=coverage[name]
  if name in v['work']:
   assert name in out
   if row['lean_status']!='complete':
    pending.append(name)
    continue
  assert row['lean_status']=='complete' and row['model_admitted']
  if name not in parents:parents[name]=check_parent(name,row)
 out[k]=dict(manifest_files=len(b['manifest']),direct_dependencies=b['dependencies'],pending_registration_dependencies=pending,checked_seal=r['seal'])
# Bind each supplied manifest hash to its own recorded source tree.
import parent_review,parent_manifests
def checked_raw(path,expected=None):
 data=get(path)
 if expected is not None:assert 'sha256:'+sha(data)==expected,path
 return data
def fetch_blob(query,kind):
 assert kind=='blob'
 rev,path=query.split(':',1)
 return get(path,rev)
parent_manifests.verify(checked_raw,fetch_blob)
parent_review.verify(checked_raw)
g.stdin.close();assert g.wait()==0
destination=d/('dependency-replay.json' if args.replay else 'dependencies.json')
destination.write_text(json.dumps(dict(commit=pin,entries=out,registered_parents=parents),indent=2)+'\n')
print(len(parents),'registered direct parents verified against receipts')
