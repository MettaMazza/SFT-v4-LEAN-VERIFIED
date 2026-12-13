from pathlib import Path
import json,subprocess,hashlib,concurrent.futures,os,signal,time
w=Path('work');r=w/'turn1064_recovery';root=(w/'pinned_authority1650/ernos-labs-sft-platform').resolve()
rows=[('astroperiod',1650,'SFT-ASTRO-PERIOD-TRANSIENT-001',36346),('starformation',1651,'SFT-ASTRO-STAR-FORMATION-001',36594),('stellarstructure',1652,'SFT-ASTRO-STELLAR-STRUCTURE-001',36591)]
for tag,n,cid,pid in rows:
 actual=subprocess.run(['ps','-p',str(pid),'-o','command='],capture_output=True,text=True).stdout
 if f'work/prepare_{tag}{n}_empirical.py' in actual:os.kill(pid,signal.SIGTERM)
 p=w/f'prepare_{tag}{n}_empirical.py';s=p.read_text();idx=s.index('result=BlindAstronomyBoundaryValidator(')
 prefix="import shutil\nlocal_root=Path("+repr(str(root))+")\nsnapshot=local_root/spec.source_snapshot_path;snapshot.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(w/'pinned"+str(n)+"'/spec.source_snapshot_path,snapshot)\n"
 s=s[:idx]+prefix+s[idx:];s=s.replace("BlindAstronomyBoundaryValidator(Path('/Volumes/One Touch/ernos-labs-sft-platform'),spec)","BlindAstronomyBoundaryValidator(local_root,spec)");p.write_text(s)
def run(row):
 tag,n,cid,pid=row
 subprocess.run(['python3',str(w/f'prepare_{tag}{n}_empirical.py')],check=True)
 s=(w/'prepare_astrovariability1594.py').read_text()
 for a,b in [('astrovariability',tag),('1594',str(n))]:s=s.replace(a,b)
 s=s[s.index("p=w/'"+tag+str(n)+"_empirical_input.json'"):]
 c=json.loads((r/'COVERAGE.json').read_text());by={x['claim_id']:x for x in c['claims']}
 exec(s,dict(w=w,r=r,json=json,subprocess=subprocess,hashlib=hashlib,deps=by[cid]['v3_registration']['dependencies']))
 print('SOURCE READY',tag,flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=2)as pool:
 for f in [pool.submit(run,row)for row in rows]:f.result()
