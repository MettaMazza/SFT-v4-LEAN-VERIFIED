from pathlib import Path
import json,hashlib,subprocess,time
w=Path('work');r=w/'turn1064_recovery';receipt=w/'NMRSpinCouplingEvidence2023_audit.json'
while not receipt.exists():
 processes=subprocess.check_output(['ps','-axo','command'],text=True)
 if 'work/build_nmrcoupling2023_grammar.py'not in processes:raise RuntimeError('Grammar builder terminal without audit; inspect actual outcome')
 time.sleep(3)
a=json.loads(receipt.read_text());assert a['status']=='PASS'and hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
for name in ['build_nmrcoupling2023_rest.py','audit_nmrcoupling2023_full.py','build_nmrcoupling2023_program_native.py','check_nmrcoupling2023_program.py','build_nmrcoupling2023_validation_native.py','check_nmrcoupling2023_full.py']:
 with (w/(name[:-3]+'.controller.log')).open('w')as f:subprocess.run(['python3',str(w/name)],stdout=f,stderr=subprocess.STDOUT,check=True)
 print('PASS',name,flush=True)
