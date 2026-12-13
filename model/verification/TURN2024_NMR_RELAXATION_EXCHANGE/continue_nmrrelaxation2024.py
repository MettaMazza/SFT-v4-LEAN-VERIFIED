from pathlib import Path
import json,hashlib,subprocess,time
w=Path('work');r=w/'turn1064_recovery';receipt=w/'NMRRelaxationExchangeEvidence2024_audit.json'
while not receipt.exists():
 processes=subprocess.check_output(['ps','-axo','command'],text=True)
 if 'work/build_nmrrelaxation2024_grammar.py'not in processes:raise RuntimeError('Grammar builder terminal without audit; inspect actual outcome')
 time.sleep(3)
a=json.loads(receipt.read_text());assert a['status']=='PASS'and hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
for name in ['build_nmrrelaxation2024_rest.py','audit_nmrrelaxation2024_full.py','build_nmrrelaxation2024_program_native.py','check_nmrrelaxation2024_program.py','build_nmrrelaxation2024_validation_native.py','check_nmrrelaxation2024_full.py']:
 with (w/(name[:-3]+'.controller.log')).open('w')as f:subprocess.run(['python3',str(w/name)],stdout=f,stderr=subprocess.STDOUT,check=True)
 print('PASS',name,flush=True)
