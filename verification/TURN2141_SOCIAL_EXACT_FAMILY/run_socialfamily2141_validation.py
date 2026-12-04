from pathlib import Path
import subprocess,json,time,hashlib
w=Path('work');p=w/'socialfamily2141_validation_program_native_build.json'
while not p.exists():time.sleep(3)
r=json.loads(p.read_text());assert r['status']=='PASS';assert hashlib.sha256(Path(r['executable']).read_bytes()).hexdigest()==r['executable_sha256']
for mode,filename in [('sources','source_cases'),('validation','empirical_cases')]:
 with(w/f'socialfamily2141_{mode}_output.json').open('w')as out,(w/f'socialfamily2141_{mode}_run.log').open('w')as err:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],*(['sources']if mode=='sources'else[])],stdout=out,stderr=err,check=True)
 actual=json.load(open(w/f'socialfamily2141_{mode}_output.json'));cases=json.load(open(w/f'socialfamily2141_{filename}.json'));expected=[dict(name=c['name'],result=c['expected'])for c in cases];assert actual==expected,[(a,b)for a,b in zip(actual,expected)if a!=b]
 (w/f'socialfamily2141_{mode}_report.json').write_text(json.dumps(dict(status='PASS',cases=len(cases),original_empirical_replay_passed=True,all_fields_and_hashes_equal=True,scope='Exact pinned source extraction, original source guard cases and complete sealed validator payload correspondence'),indent=2)+'\n');print('PASS',mode,len(cases),flush=True)
with(w/'socialfamily2141_words_output.json').open('w')as out,(w/'socialfamily2141_words_run.log').open('w')as err:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'words'],stdout=out,stderr=err,check=True)
a=json.load(open(w/'socialfamily2141_words_output.json'));b=json.load(open(w/'socialfamily2141_words_expected.json'));assert a==b
(w/'socialfamily2141_words_report.json').write_text(json.dumps(dict(status='PASS',cases=len(a),comparison='Native title and ordered abstract-key extraction compared directly for all21 original snapshots'),indent=2)+'\n');print('PASS ordered words',len(a),flush=True)
