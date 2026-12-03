from pathlib import Path
import json,hashlib,shutil,datetime
w=Path('work');base=Path('/Volumes/One Touch/SFT native runtime/frozen checkpoints');base.mkdir(exist_ok=True);records=[]
def inventory(root):
 out={}
 for p in root.rglob('*'):
  if p.is_file():
   h=hashlib.sha256()
   with p.open('rb')as f:
    for b in iter(lambda:f.read(1048576),b''):h.update(b)
   out[str(p.relative_to(root))]=dict(bytes=p.stat().st_size,sha256=h.hexdigest())
 return out
def matches(root,expected):
 actual=inventory(root)
 return all(actual.get(k)==v for k,v in expected.items()) and all(Path(k).name.startswith('._')for k in actual.keys()-expected.keys())
for turn in range(2014,2020):
 source=(w/f'checkpoint{turn}_files').absolute();target=base/source.name
 if source.is_symlink():continue
 before=inventory(source)
 if not target.exists():shutil.copytree(source,target)
 assert matches(target,before),str(source)
 backup=source.with_name(source.name+'.verified-relocation-backup');assert not backup.exists();source.rename(backup)
 source.symlink_to(target,target_is_directory=True)
 assert matches(source,before),str(source)
 shutil.rmtree(backup)
 records.append(dict(source=str(source),target=str(target),files=len(before),bytes=sum(x['bytes']for x in before.values()),sha256_manifest=before))
 print('Verified relocation',source.name,len(before),'files',flush=True)
(w/'frozen_checkpoint_relocation2024.json').write_text(json.dumps(dict(status='PASS',time=datetime.datetime.now(datetime.timezone.utc).isoformat(),records=records),indent=2)+'\n')
