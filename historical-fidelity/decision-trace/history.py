from pathlib import Path as P
import subprocess as sp,json,hashlib,os,re
h=P(__file__).resolve().parent;os.chdir(h.parents[1])
rows=json.loads((h/'chain.json').read_text())
pin=json.loads((h.parent/'adverse-review/screen.json').read_text())['pin']
git=['git','-C','../ernos-labs-sft-platform']
paths=set(p for r in rows for p in r['v3_files'])|{'tools/build_physics_grand_lock_input.py','tools/build_physics_grand_lock_empirical_input.py','sft/physics/grand_lock_empirical_v1.py'}
log=sp.check_output(git+['log','--full-history','--format=@@%H|%as|%an|%s','--name-status',pin,'--',*sorted(paths)],stderr=sp.DEVNULL).decode()
proc=sp.Popen(git+['cat-file','--batch'],stdin=sp.PIPE,stdout=sp.PIPE,stderr=sp.DEVNULL)
hist={p:[] for p in paths}
for block in log.split('@@')[1:]:
 header,*changes=block.splitlines();commit,date,author,subject=header.split('|',3)
 for line in changes:
  if not line:continue
  p=line.split('\t')[-1]
  if p not in hist:continue
  event=dict(commit=commit,date=date,account_label=author,subject=subject,change=line[0])
  if line[0]!='D':
   proc.stdin.write((commit+':'+p+'\n').encode());proc.stdin.flush()
   blob,kind,size=proc.stdout.readline().split();b=proc.stdout.read(int(size));assert proc.stdout.read(1)==b'\n'
   event['sha256']=hashlib.sha256(b).hexdigest()
   if p.endswith(('registration.json','certificate.json')):
    x=json.loads(b);event['declared']={k:x[k] for k in ['statement','exact_result','falsification_condition','provenance_classes','dependencies'] if k in x}
  hist[p].append(event)
proc.stdin.close();proc.wait()
for p,events in hist.items():
 assert events,p
 events.reverse()
for r in rows:
 for p,d in r['v3_files'].items():assert hist[p][-1].get('sha256')==d,p
 print(r['id'][9:],[(e['date'],e['change']) for e in hist[r['paths'][0]]])
(h/'revisions.json').write_text(json.dumps(hist,indent=2,sort_keys=True)+'\n')
