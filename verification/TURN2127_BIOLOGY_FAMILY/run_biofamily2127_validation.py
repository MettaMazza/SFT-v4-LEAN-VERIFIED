from pathlib import Path
import subprocess,json,hashlib,time
w=Path('work');p=w/'biofamily2127_validation_program_native_build.json'
while not p.exists():time.sleep(3)
r=json.loads(p.read_text());assert r['status']=='PASS'
assert hashlib.sha256(Path(r['executable']).read_bytes()).hexdigest()==r['executable_sha256']
for name,args in [('sources',['sources']),('validation',[])]:
 with(w/f'biofamily2127_{name}_output.json').open('w')as out,(w/f'biofamily2127_{name}_run.log').open('w')as err:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],*args],stdout=out,stderr=err,check=True)
 a=json.loads((w/f'biofamily2127_{name}_output.json').read_text())
 if name=='sources':
  assert a['original']=={'error':json.load(open(w/'biofamily2127_original_target.json'))['error']}
  assert a['post_guard']=={'ok':json.load(open(w/'biofamily2127_downstream_target_expected.json'))}
  assert a['registration']==json.load(open(w/'biofamily2127_registration_expected.json'))
 else:
  cases=json.load(open(w/'biofamily2127_empirical_cases.json'));expected=[dict(name=c['name'],result=c['expected'])for c in cases]
  assert a==expected,[(x,y)for x,y in zip(a,expected)if x!=y]
 (w/f'biofamily2127_{name}_report.json').write_text(json.dumps(dict(status='PASS',original_empirical_replay_passed=False,native_reproduces_original_rejection=True,downstream_cases=1 if name=='sources' else 2,scope='Exact raw-pinned rejection and guard-isolated downstream source/validator operations; no successful raw original empirical replay claimed.'),indent=2)+'\n')
 print('PASS',name,flush=True)
