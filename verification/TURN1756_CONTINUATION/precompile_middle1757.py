"""Use spare guarded slots for already-staged proof files; register nothing."""
from pathlib import Path
import json,subprocess,concurrent.futures
w=Path('work');rows=json.loads((w/'social1706_rows.json').read_text())[-12:-6]
for _,module,tag,n in rows:
 p=w/f'build_{tag}{n}_core.py';s=p.read_text()
 if '# Shared core-build lock1757'not in s:
  prefix=f'''# Shared core-build lock1757: preserve a completed hash-bound core audit.
import fcntl as _fc,json as _json,hashlib as _hash,sys as _sys
from pathlib import Path as _Path
_corelock=_Path('work/{tag}{n}_core.lock').open('a')
_fc.flock(_corelock,_fc.LOCK_EX)
_report=_Path('work/{tag}{n}_core_entry_audit_report.json')
if _report.exists():
 _a=_json.loads(_report.read_text())
 if _a.get('status')=='PASS' and all(_hash.sha256((_Path('work/turn1064_recovery/SFT/SocialCollectiveSystems')/(m+'.lean')).read_bytes()).hexdigest()==h for m,h in _a['source_sha256'].items()):
  print('REUSE existing verified core');_sys.exit(0)
'''
  p.write_text(prefix+s)
def build(row):
 _,module,tag,n=row
 with(w/f'{tag}{n}_middle_precompile1757.log').open('w')as f:subprocess.run(['python3',str(w/f'build_{tag}{n}_core.py')],stdout=f,stderr=subprocess.STDOUT,check=True)
 print('CORE READY',n,module,flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=4)as pool:
 for f in [pool.submit(build,row)for row in rows]:f.result()
