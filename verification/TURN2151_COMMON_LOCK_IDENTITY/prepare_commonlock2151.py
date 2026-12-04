from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_primevacuum2150_program.py').read_text().replace('primevacuum2150','commonlock2151').replace('PRIME_VACUUM as spec','LOCK as spec').replace('prime_vacuum_rows','lock_identity')
s=s.replace("+[f'claims/{d}/{kind}.json' for d in spec.dependencies for kind in ['registration','certificate']]",'''\nrows=json.load(open(stage/'census/claims.json'))['claims']
for d in spec.dependencies:
 wanted=next(row['receipt_hash']for row in rows if row['claim_id']==d);matches=[]
 paths=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','ls-tree','-r','--name-only',pin,'claims/'+d],text=True).splitlines()
 for f in paths:
  if Path(f).name.startswith('certificate') and f.endswith('.json'):
   raw=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f])
   if json.loads(raw).get('engine_receipt_hash')==wanted:matches.append(f)
 assert len(matches)==1,(d,matches)
 files.extend(['claims/'+d+'/registration.json',matches[0]])''')
(w/'prepare_commonlock2151_program.py').write_text(s)
