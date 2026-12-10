"""Authenticate prerequisite evidence and replay both receipt generations in Lean."""
from pathlib import Path as P
import ast,hashlib,io,json,tempfile,zipfile

d=P(__file__).resolve().parent
root=d.parents[1]
release_hash='a99706766815af6401cf85f6f40f99898faec8165e4c66a2906167f0066d08d6'
manifest_name='REPOSITORY_SHA256_MANIFEST.json'
sha=lambda b:hashlib.sha256(b).hexdigest()
load=lambda p:json.loads(P(p).read_text())
def identity_of(value):
 return 'sha256:'+sha(json.dumps(value,sort_keys=True,separators=(',',':')).encode())

def external_hash(cert,answer):
 envelope=dict(validator_id=cert['claim_id'].lower()+'-independent-python/1',
               implementation_hash=cert['independent_implementation_hash'],
               validated_seal_hash=cert['derivation_seal_hash'],
               certificate_hash=identity_of(answer['certificate']),
               recomputed_from_declared_inputs=answer['recomputed_from_declared_inputs'],
               passed=answer['passed'])
 assert identity_of(envelope)==cert['external_validation_hash']
 return identity_of(envelope)

def independent_cases(name,payload,seal,get):
 source=get('claims/'+name+'/independent_validator.py')
 spec={node.targets[0].id:ast.literal_eval(node.value) for node in ast.parse(source).body
       if isinstance(node,ast.Assign) and node.targets[0].id in ('CLAIM_ID','DOMAINS','SURVIVOR')}
 assert spec['CLAIM_ID']==name
 original=dict(payload,claim_id=name,seal_hash=seal)
 census=payload['census']
 decisions=payload['decisions']
 controls=payload['controls']
 assert decisions[0]['survives'] is False and controls[0]['passed'] is True
 cases=dict(original=original,
            omitted_candidate=dict(original,census=dict(census,candidates=census['candidates'][:-1])),
            additional_survivor=dict(original,decisions=[dict(decisions[0],survives=True),*decisions[1:]]),
            failed_control=dict(original,controls=[dict(controls[0],passed=False),*controls[1:]]))
 return spec,cases

def replay(turn,expected,derivation,cert,history,get,lean):
 module={'485':'WorkEnergy','486':'Conservation','523':'FirstLaw'}[turn]
 program=P(f'verification/TURN_{turn}_{module}Program{turn}.lean')
 driver=P(f'verification/TURN_{turn}_{module}ValidationProgram{turn}.lean')
 file='nist-chemistry-webbook.html' if turn=='523' else 'nist-codata-2022-allascii.txt'
 data=get('experiments/external_sources/physics/snapshots/'+file)
 isolation=expected['isolation_certificate']
 output=json.loads(lean('--run',program,derivation['registration']['source_hash']))
 assert output.pop('unknown_id')=='StopIteration' and output==derivation,module
 seal=identity_of(dict(engine_id='sft-v3-single-admission-engine/1',**output))
 assert seal==expected['validated_seal_hash'],module
 with tempfile.TemporaryDirectory() as tmp:
  spec,cases=independent_cases(cert['claim_id'],output,seal,get)
  request=P(tmp)/'cases.json'
  request.write_text(json.dumps(dict(spec=spec,cases=list(cases.values()))))
  checker=d/'ParentValidator.lean'
  lines=lean('--run',checker,request).splitlines()
  assert len(lines)==len(cases)==len(history)
  answers=dict(zip(cases,map(json.loads,lines)))
  for case in history:
   answer=answers[case['case']]
   assert answer['passed']==case['expected']
   assert answer==dict(case['actual'],validated_seal_hash=seal)
  external=external_hash(cert,answers['original'])
  snapshot=P(tmp)/file
  snapshot.write_bytes(data)
  command=['--run',driver,snapshot,seal,
           isolation['host_platform'],isolation['python_implementation']]
  actual=json.loads(lean(*command))
  assert actual==expected,(module,[key for key in expected if actual.get(key)!=expected[key]])
 return dict(program=str(program),program_sha256=sha(program.read_bytes()),derivation_seal=seal,
             independent_driver_sha256=sha(checker.read_bytes()),independent_cases=answers,external_hash=external,
             driver=str(driver),driver_sha256=sha(driver.read_bytes()),snapshot_sha256=sha(data),
             empirical_hash=identity_of(actual))

turns={'SFT-PHYS-MECH-WORK-ENERGY-001':('485','WorkEnergy'),
       'SFT-PHYS-MECH-CONSERVATION-001':('486','Conservation'),
       'SFT-PHYS-THERMO-FIRST-LAW-001':('523','FirstLaw')}

def programs(turn,module):
 return [P(f'verification/TURN_{turn}_{module}{kind}Program{turn}.lean') for kind in ('','Validation')]

def drivers():
 return [d/'ParentModules.lean',d/'ParentValidator.lean',*(p for pair in turns.values() for p in programs(*pair))]

def logs(turn,module):
 prefix='thermo' if turn=='523' else ''
 return [f'verification/TURN_{turn}_audit{prefix}{turn}_{module}.log']+(
     ['verification/TURN_485_energy485_audit.log'] if turn=='485' else [])

def release():
 local=d/manifest_name
 path=local if local.exists() else root.parent/'SFT v4 publication bundles/0.6'/manifest_name
 data=path.read_bytes()
 assert sha(data)==release_hash
 return data

def local_files():
 for row in load(d/'dependencies.json')['registered_parents'].values():
  yield row['evidence']
  yield from row['current_modules']
  yield from row.get('saved_output_binding',{}).get('artifacts',{})
 for pair in turns.values():yield from logs(*pair)

def local_evidence():
 manifest=json.loads(release())
 assert manifest['version']=='0.6'
 published={x['path']:x['sha256'] for x in manifest['files']}
 assert len(published)==len(manifest['files'])
 parents=load(d/'dependencies.json')['registered_parents']
 sources={};recorded=set();saved=set();report={}
 for name,row in parents.items():
  proof=load(root/row['evidence'])
  assert sha((root/row['evidence']).read_bytes())==row['sha256']
  assert proof['claim_id']==name and proof['status']=='complete'
  assert proof['source_commit']==load(d/'dependencies.json')['commit']
  modules=row['current_modules']
  direct=set()
  for key,digest in proof.get('lean_source_sha256',{}).items():
   [path]=[p for p in modules if p==key or P(p).stem==key]
   assert modules[path]==digest
   direct.add(path)
  assert direct==set(row['matched_recorded_module_hashes'])
  recorded.update(direct)
  for path,digest in modules.items():
   assert sources.setdefault(path,digest)==sha((root/path).read_bytes())==digest
   if path in published:assert published[path]==digest
  edition={p for p in modules if p in published}
  assert direct|edition==set(modules)
  r=dict(modules=len(modules),completion_hashes=len(direct),edition_matches=len(edition),
         both=len(direct&edition),without_either=[],saved_axiom_names=[])
  if name in turns:
   pair=turns[name]
   files=[row['evidence'],*logs(*pair),*map(str,programs(*pair)),*row['saved_output_binding']['artifacts']]
   for p in files:assert sha((root/p).read_bytes())==published[p],p
   for p,digest in row['saved_output_binding']['artifacts'].items():assert published[p]==digest
   lines={line for p in logs(*pair) for line in (root/p).read_text().splitlines()}
   names=set(proof['audited_declarations'])
   assert all("'"+n+"' does not depend on any axioms" in lines for n in names)
   r['saved_axiom_names']=sorted(names)
   saved.update(names)
  report[name]=r
 edition=set(sources)&published.keys()
 expected=''.join('import '+p[:-5].replace('/','.')+'\n' for p in sorted(sources))+'\n'
 expected+=''.join('#print axioms '+n+'\n' for n in sorted(saved))
 assert (d/'ParentModules.lean').read_text()==expected
 assert len(parents)==22 and set(sources)==recorded|edition
 return dict(modules=len(sources),completion_hashes=len(recorded),edition_matches=len(edition),
             both=len(recorded&edition),edition_only=sorted(edition-recorded),
             saved_declarations=len(saved),fresh_lean_execution=False,parents=report)

def snapshot(turn):
 return 'experiments/external_sources/physics/snapshots/'+('nist-chemistry-webbook.html' if turn=='523' else 'nist-codata-2022-allascii.txt')

def verify(raw,lean=None):
 if not __debug__:raise RuntimeError('Prerequisite checks require assertions')
 inventory=local_evidence()
 assert inventory==load(d/'parent-evidence.json')
 state=load(d/'dependencies.json')
 parents=state['registered_parents']
 entries=state['entries']
 get=lambda p:json.loads(raw(p))
 claimed=set()
 for name,row in entries.items():
  deps=get('claims/'+name+'/registration.json')['dependencies']
  assert deps==row['direct_dependencies']
  claimed.update(deps)
 assert claimed-set(entries)==parents.keys()
 assert {k for k,v in parents.items() if v['differing_fields']}==turns.keys()
 versions=load(d/'versions.json')
 assert versions['commit']==state['commit']
 archive=raw(versions['archive'],versions['archive_sha256'])
 replayed={}
 with zipfile.ZipFile(io.BytesIO(archive)) as old:
  for name,row in parents.items():
   base='claims/'+name+'/'
   raw(base+'registration.json','sha256:'+row['registration_sha256'])
   original=get(base+'certificate.json')
   assert original['claim_id']==name and original['engine_receipt_path']==row['certificate_receipt']
   assert original['engine_receipt_hash']==row['certificate_identity']
   def receipt(path,digest):
    r=get(path)
    assert r.pop('receipt_hash')==digest==identity_of(r)
    assert r['claim_id']==name and r['model_admitted'] is True
    return r
   frozen=receipt(row['certificate_receipt'],row['certificate_identity'])
   current=receipt(row['receipt'],row['receipt_identity'])
   fields=['derivation_seal_hash','external_validation_hash','empirical_validation_hash']
   assert [f for f in fields if f not in original]==row['omitted_certificate_fields']
   for field in fields:
    if field in original:assert original[field]==frozen[field]
   assert {f:dict(registry=current[f],certificate_receipt=frozen[f]) for f in fields if current[f]!=frozen[f]}==row['differing_fields']
   if name not in turns:continue
   turn,module=turns[name]
   binding=row['saved_output_binding']
   proof=load(root/row['evidence'])
   raw(proof['source_path'],'sha256:'+proof['source_sha256'])
   raw(snapshot(turn))
   validator=raw(base+'independent_validator.py')
   implementation=identity_of([dict(path='independent_validator.py',content_hash='sha256:'+sha(validator))])
   later=get(binding['readmission_certificate'])
   assert later['claim_id']==name and later['engine_receipt_hash']==row['receipt_identity']
   assert later['engine_receipt_path']==row['receipt'] and later['exact_result']==original['exact_result']
   def artifact(kind):
    [p]=[p for p in binding['artifacts'] if '_'+kind+turn+'_' in p]
    return load(root/p)
   payload=artifact('program')
   assert payload.pop('unknown_id')=='StopIteration'
   assert payload['registration']['source_hash']==original['source_manifest_hash']
   assert get(base+'candidate_census.json')==dict(claim_id=name,**payload['census'])
   assert get(base+'elimination_receipt.json')==dict(claim_id=name,decisions=payload['decisions'],closure=payload['closure'])
   assert get(base+'controls.json')==dict(claim_id=name,controls=payload['controls'])
   assert len(payload['census']['candidates'])==len(payload['decisions'])==256
   history=artifact('independent')
   [answer]=[x['actual'] for x in history if x['case']=='original']
   assert answer['validated_seal_hash']==binding['independent_test_seal_label']
   assert answer['passed'] is True and all(x['actual']['passed']==x['expected'] for x in history)
   path=base+'empirical_validation.json'
   before=json.loads(old.read(path));after=get(path)
   assert before.pop('claim_id')==after.pop('claim_id')==name
   assert after==artifact('validation') and before['measurements']==after['measurements']
   assert before['passed']==after['passed']
   for label,cert,admitted,empirical in [('frozen',original,frozen,before),('readmission',later,current,after)]:
    expected=dict(payload,registration=dict(payload['registration'],source_hash=cert['source_manifest_hash']))
    seal=identity_of(dict(engine_id=admitted['engine_id'],**expected))
    assert seal==cert['derivation_seal_hash']==admitted['derivation_seal_hash']==empirical['validated_seal_hash']
    assert identity_of(empirical)==cert['empirical_validation_hash']==admitted['empirical_validation_hash']
    assert implementation==cert['independent_implementation_hash']
    assert identity_of(answer['certificate'])==cert['independent_certificate_hash']
    assert external_hash(cert,answer)==admitted['external_validation_hash']
    spec,cases=independent_cases(name,expected,seal,raw)
    assert set(cases)=={x['case'] for x in history} and len(history)==4
    if lean is not None:
     replayed.setdefault(name,{})[label]=replay(turn,empirical,expected,cert,history,raw,lean)
 print('Verified 22 prerequisite records, 166 module identities and six seal bindings from saved evidence.')
 if lean is not None:
  lines=lean(d/'ParentModules.lean').decode().splitlines()
  names=sorted({n for r in inventory['parents'].values() for n in r['saved_axiom_names']})
  assert lines==["'"+n+"' does not depend on any axioms" for n in names]
  assert len(replayed)==3 and all(len(x)==2 for x in replayed.values())
  print('Replayed six parent derivations and empirical comparisons, 24 independent cases and',len(names),'axiom checks.')
 return replayed
