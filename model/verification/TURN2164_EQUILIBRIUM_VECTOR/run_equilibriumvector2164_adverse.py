from pathlib import Path
import json,subprocess,concurrent.futures,time,hashlib
w=Path('work');root=w/'equilibriumvector2164_adverse';root.mkdir(exist_ok=True);base=json.load(open(w/'equilibriumvector2164_empirical_input.json'));cases=[]
def config(name):
 c=json.loads(json.dumps(base));p=root/(name+'.json');return c,p
c,p=config('vector_hash');v=root/'changed_vector.json';v.write_bytes(Path(base['vector_path']).read_bytes()+b' ');c['vector_path']=str(v.resolve());p.write_text(json.dumps(c));cases.append(('vector_hash',p,'Chemistry VALID vector file changed'))
c,p=config('omitted_membership');reg=json.load(open(base['registry_path']));reg['vector_claim_ids']['003']=reg['vector_claim_ids']['003'][:-1];v=root/'changed_registry.json';v.write_text(json.dumps(reg));c['registry_path']=str(v.resolve());p.write_text(json.dumps(c));cases.append(('omitted_membership',p,'VALID dependency membership changed'))
c,p=config('member_file_hash');v=root/'changed_registration.json';v.write_bytes(Path(c['files'][0]['path']).read_bytes()+b' ');c['files'][0]['path']=str(v.resolve());p.write_text(json.dumps(c));cases.append(('member_file_hash',p,'VALID registration changed for SFT-CHEM-ACTIVITY-NONIDEAL-COMPOSITION-009'))
while not(w/'equilibriumvector2164_empirical_report.json').exists():time.sleep(3)
assert json.load(open(w/'equilibriumvector2164_empirical_report.json'))['status']=='PASS';receipt=json.load(open(w/'equilibriumvector2164_empirical_native_build.json'));assert hashlib.sha256(Path(receipt['executable']).read_bytes()).hexdigest()==receipt['executable_sha256']
def run(case):
 name,p,expected=case;out=root/(name+'_output.json')
 with out.open('w')as f,(root/(name+'.log')).open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',receipt['executable'],str(p.resolve())],stdout=f,stderr=log,check=True)
 actual=json.load(open(out));assert actual=={'error':expected},(name,actual);return dict(case=name,status='PASS',source_error=expected)
with concurrent.futures.ThreadPoolExecutor(max_workers=3)as pool:results=list(pool.map(run,cases))
(w/'equilibriumvector2164_empirical_adverse_report.json').write_text(json.dumps(dict(status='PASS',cases=results),indent=2)+'\n');print('PASS all3original empirical guard cases',flush=True)
