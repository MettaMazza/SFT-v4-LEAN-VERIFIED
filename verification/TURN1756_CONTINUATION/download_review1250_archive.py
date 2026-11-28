from pathlib import Path
import argparse,json,hashlib,urllib.request,subprocess,sys,os
p=argparse.ArgumentParser();p.add_argument('--commit',required=True);a=p.parse_args();assert len(a.commit)==40 and all(c in '0123456789abcdef'for c in a.commit)
out=Path('work/release1250');out.mkdir(exist_ok=True);dest=out/('github-review-'+a.commit+'.zip');url='https://codeload.github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/zip/'+a.commit
if not dest.exists():
 tmp=dest.with_suffix('.zip.part');h=hashlib.sha256();count=0
 with urllib.request.urlopen(url,timeout=60)as response,tmp.open('wb')as f:
  while True:
   b=response.read(1024*1024)
   if not b:break
   f.write(b);h.update(b);count+=len(b)
 tmp.replace(dest);(out/'review_archive_download.json').write_text(json.dumps({'commit':a.commit,'url':url,'bytes':count,'sha256':h.hexdigest()},indent=2));print('Downloaded',count,'bytes',flush=True)
subprocess.run([sys.executable,'work/check_release_archive1250.py','--commit',a.commit,'--archive',str(dest),'--report',str(out/'review_archive_verified.json')],check=True)
full=out/'SFT_FULL_SOURCE_AND_EVIDENCE.zip'
if not full.exists():os.link(dest,full)
else:assert full.samefile(dest)
print('Immutable full review archive verified; no publication',flush=True)
