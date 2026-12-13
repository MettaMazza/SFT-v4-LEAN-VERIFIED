from pathlib import Path
import subprocess,sys,json
r=Path('milestone2250/review');order=json.loads((r/'translation-order.json').read_bytes())['entries']
for e in order:
 n=e['position']
 if n<2057 or n>2218 or not e['claim'].endswith('-001'):continue
 name=e['module'].split('.')[-1][:-12]
 p=subprocess.run([sys.executable,'milestone2250/prepare_family.py',str(n),name],capture_output=True,text=True)
 print(n,name,p.returncode,(p.stderr or '')[-500:],flush=True)
