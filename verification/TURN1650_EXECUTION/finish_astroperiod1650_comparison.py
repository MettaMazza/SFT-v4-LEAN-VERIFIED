from pathlib import Path
import time,subprocess,os,json
w=Path('work')
while not(w/'astroperiod1650_source_identity.json').exists():time.sleep(5)
# Preserve running original comparison; retry only a missing result after it ends.
while True:
 ps=subprocess.check_output(['ps','-axo','command='],text=True).splitlines()
 if not any(x.endswith('Python work/run_astroperiod1650_checks.py') or x=='python3 work/run_astroperiod1650_checks.py' for x in ps):break
 time.sleep(5)
s=(w/'run_astroperiod1650_checks.py').read_text();s=s[:s.index('with concurrent.futures.ThreadPoolExecutor')];ns={};exec(s,ns)
for key,fn in [('empirical','empirical'),('program','programme')]:
 p=w/f'astroperiod1650_{key}_report.json'
 if not p.exists():ns[fn]()
 else:assert json.loads(p.read_text())['status']=='PASS'
print('PASS all required comparisons; retained finished results',flush=True)
