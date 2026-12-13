from pathlib import Path
import subprocess,sys,json,hashlib,datetime
w=Path('work');r=w/'turn1064_recovery';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';rows=[]
for turn,cid in [(2088,'SFT-PHYS-TESLA-BOUNDED-CAVITY-078'),(2089,'SFT-PHYS-TESLA-ODD-QUARTER-WAVE-079'),(2090,'SFT-PHYS-TESLA-LONGITUDINAL-TRANSVERSE-080')]:
 for f in ['sft/physics/tesla_resonance_family_execution_v2.py','generated/physics/tesla_resonance_family_validator_v2.py',f'claims/{cid}/execution_v2.py']:
  p=w/'pinned1312'/f;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f]))
 # Preserve all preceding reports; create separately named final-execution comparisons.
 script=(w/f'prepare_tesla{turn}_program.py').read_text().replace('tesla_resonance_family_execution_v1.py','tesla_resonance_family_execution_v2.py').replace("+'/execution.py'","+'/execution_v2.py'").replace(f'tesla{turn}_',f'tesla{turn}_final_')
 p=w/f'prepare_tesla{turn}_final2091.py';p.write_text(script);subprocess.run([sys.executable,str(p)],check=True)
 manifest=json.load(open(w/f'tesla{turn}_final_program_manifest.json'))
 with(w/f'tesla{turn}_final_program_output.json').open('w')as out:
  subprocess.run([sys.executable,f'work/build_tesla{turn}_entry_native.py','--execute',manifest['manifest_hash']],stdout=out,check=True)
 check=(w/f'check_tesla{turn}_outputs.py').read_text().replace(f'tesla{turn}_',f'tesla{turn}_final_').replace('tesla_resonance_family_validator_v1.py','tesla_resonance_family_validator_v2.py');p=w/f'check_tesla{turn}_final2091.py';p.write_text(check);subprocess.run([sys.executable,str(p)],check=True)
 rows.append(dict(claim_id=cid,turn=turn,execution_file=f'claims/{cid}/execution_v2.py',manifest_hash=manifest['manifest_hash'],status='PASS',original_native_modules_reused=True))
(w/'tesla2091_predecessor_final_bindings.json').write_text(json.dumps(dict(status='PASS',rows=rows,at=datetime.datetime.now(datetime.timezone.utc).isoformat()),indent=2)+'\n')
print('PASS three final certificate-bound executions; no proof rebuilds',flush=True)
