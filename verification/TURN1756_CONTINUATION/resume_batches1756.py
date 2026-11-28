from pathlib import Path
import json,subprocess,concurrent.futures,hashlib
w=Path('work');r=w/'turn1064_recovery'
rows=[x for f in ['remaining_astronomy1669_rows.json','social1706_rows.json'] for x in json.loads((w/f).read_text()) if x[3]>=1699]
def passed(tag,n,kind):
 p=w/f'{tag}{n}_{kind}_report.json'
 if not p.exists():return False
 d=json.loads(p.read_text());assert d['status']=='PASS',p
 if isinstance(d.get('source_sha256'),dict):
  family='AstronomyCosmology'if n<1705 else 'SocialCollectiveSystems'
  assert all(hashlib.sha256((r/'SFT'/family/(m+'.lean')).read_bytes()).hexdigest()==v for m,v in d['source_sha256'].items()),p
 return True
def script(name):
 with(w/(name+'_resume1756.log')).open('w')as f:subprocess.run(['python3',str(w/(name+'.py'))],stdout=f,stderr=subprocess.STDOUT,check=True)
def build(row):
 _,module,tag,n=row
 if all(passed(tag,n,k)for k in ['full_entry_audit','program','empirical']):print('RETAIN',n,module,flush=True);return
 if not passed(tag,n,'core_entry_audit'):script(f'build_{tag}{n}_core')
 if not passed(tag,n,'full_entry_audit'):script(f'build_{tag}{n}_rest')
 if not passed(tag,n,'empirical'):script(f'build_{tag}{n}_native')
 src=(w/f'run_{tag}{n}_checks.py').read_text()
 src=src.replace('jobs=[pool.submit(empirical),pool.submit(programme)]',"jobs=[]\n if not (w/'"+f'{tag}{n}_empirical_report.json'+"').exists():jobs.append(pool.submit(empirical))\n if not (w/'"+f'{tag}{n}_program_report.json'+"').exists():jobs.append(pool.submit(programme))")
 name=f'run_{tag}{n}_remaining1756';(w/(name+'.py')).write_text(src);script(name)
 assert all(passed(tag,n,k)for k in ['full_entry_audit','program','empirical'])
 print('VERIFIED',n,module,flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=6)as pool:
 for f in [pool.submit(build,row)for row in rows]:f.result()
print('ALL REMAINING NATIVE STAGES VERIFIED',flush=True)
