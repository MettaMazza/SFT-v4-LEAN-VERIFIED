from pathlib import Path
import json,hashlib,subprocess,time,sys
w=Path('work');r=w/'turn1064_recovery';p=w/'ElectronNeutronDiffractionEvidence2037_audit.json'
while not p.exists():
 ps=subprocess.check_output(['ps','-axo','command='],text=True)
 if not any(line.endswith('python3 work/build_electronneutron2037_grammar.py')or line.endswith('Python work/build_electronneutron2037_grammar.py')for line in ps.splitlines()):
  if p.exists():break
  raise RuntimeError('Grammar builder terminal without Evidence audit; inspect retained log')
 time.sleep(10)
a=json.loads(p.read_text());assert a['status']=='PASS' and hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
subprocess.run([sys.executable,'work/build_electronneutron2037_rest.py'],check=True)
