"""Build the cumulative local review, using the frozen earlier package and recorded receipts."""
import hashlib,json,re,shutil,zipfile
from datetime import datetime,timezone
from pathlib import Path
root=Path(__file__).resolve().parent.parent
d=root/'milestone2500';r=d/'review';old=root/'milestone2250';pin=root/'milestone1500/pinned'
def read(p):return json.loads(p.read_bytes())
def write(p,obj):
 t=p.with_suffix('.pending');t.write_text(json.dumps(obj,indent=2,ensure_ascii=False)+'\n');t.replace(p)
def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  for block in iter(lambda:f.read(1048576),b''):h.update(block)
 return h.hexdigest()
def main():
 state=read(root/'CONTINUATION_STATE.json');cursor=state['translation_cursor'];cov=read(root/'COVERAGE.json')
 assert cursor['position']==cov['summary']['translated_entries']==2500 and cursor['next_position']==2501
 entries=read(r/'translation-order.json')['entries'];assert [e['position'] for e in entries]==list(range(2251,2501))
 claims={row['claim_id']:row for row in cov['claims']}
 files={};hashes={};seen=set()
 def add(p,h=None):
  assert p.is_file() and '..' not in p.parts,p
  key=str(p.relative_to(root));files[key]=p
  if h:assert hashes.setdefault(key,h.removeprefix('sha256:'))==h.removeprefix('sha256:'),key
 def imports(p):
  if p in seen:return
  seen.add(p);add(p)
  for name in re.findall(r'(?m)^\s*(?:public\s+)?import\s+(SFT(?:\.[a-zA-Z0-9_]+)+)',p.read_text()):imports(root/(name.replace('.','/')+'.lean'))
 def receipt(p,h=None):
  add(p,h);a=read(p);assert a['exit']==0
  src=root/a['spec']['src'];imports(src);add(src,a['spec']['source']);add(p.with_suffix('.log'),a['log'])
 for tag in ['Review2500Run','FiniteProductIdentities','FiniteProductCensus']:
  receipt(root/('milestone1500/checks/'+tag+'.json'))
 previous=read(old/'package-receipt.json')
 add(old/previous['archive'],previous['sha256']);add(old/'package-receipt.json')
 for p in ['lean-toolchain','COVERAGE.json','CONTINUATION_STATE.json','historical-fidelity/assembly/dependency-order.json','historical-fidelity/assembly/earlier-links.json']:
  add(root/p)
 for p in ['lakefile.toml','lakefile.lean','lake-manifest.json','reference/CORRESPONDENCE.json']:
  if (root/p).is_file():add(root/p)
 paper=root/'ZENODO_PAPER_DRAFT.txt';body=paper.read_text()
 frozen=d/'SFT-2500-cumulative-manuscript.txt';frozen.write_text(body);add(frozen)
 frozenTime=d/'TIMELINE-through-2500.txt';shutil.copyfile(root/'TIMELINE.txt',frozenTime);add(frozenTime)
 prior=read(root/'milestone1750/review/protected-inputs.json');add(root/'milestone1750/review/protected-inputs.json')
 for p,h in prior['files'].items():add(pin/p,h)
 for name in ['historical-outcomes','family-history']:
  for p,h in read(r/(name+'.json'))['files'].items():add(pin/p,h)
 for p,h in read(r/'earlier-receipt-files.json').items():add(pin/p,h)
 for p in (root/'milestone1500/earlier').rglob('*.json'):
  if not p.name.startswith('.'):add(p)
 for e in read(r/'earlier-evidence.json')['claims'].values():
  if e.get('completion_evidence'):add(root/e['completion_evidence'])
  for path in e.get('lean_modules') or []:imports(root/path)
 nav=['# Dependency index for positions 2,251–2,500','',
   'Each entry links its compilation receipt, V1/V2 lineage and pinned V3 source manifest. The receipt gives the manuscript section and the exact Lean source files.','']
 for e in entries:
  i=e['position'];cid=e['claim'];a=read(d/f'{i}.json');src=read(r/f'{i}-source.json');cfg=read(r/f'{i}-runtime.json')
  assert a['position']==i and a['claim']==cid==cfg['id']==src['id'] and a['section']==i+261
  assert claims[cid]['lean_status']=='compiled' and claims[cid]['translation_position']==i
  assert f"{a['section']}.1. Candidate grammar and controls" in body
  assert a['next']==(entries[i-2250]['claim'] if i<2500 else cursor['next'])
  add(d/f'{i}.json')
  for p,h in a['compiled'].items():receipt(root/p,h)
  for row in cfg['manifest']+cfg['runtime_inventory']:add(pin/row['path'],row['content_hash'])
  for p in (src['validator'],src['certificate'],src['execution']):add(pin/p)
  for name in ['registration','candidate_census','elimination_receipt','controls','empirical_validation']:add(pin/'claims'/cid/(name+'.json'))
  nav.append(f"- {i:,}. {cid} · section {a['section']} · [Lean receipt](../{i}.json) · [V1/V2 lineage]({i}-lineage.json) · [V3 manifest]({i}-source.json)")
 (r/'EntryIndex.md').write_text('\n'.join(nav)+'\n')
 for p in r.iterdir():
  if p.is_file() and not p.name.startswith('.'):add(p)
 for p in d.glob('*.py'):
  if not p.name.startswith('.'):add(p)
 add(d/'manuscript_equations.txt')
 module_names = {src.stem for src in seen}
 for p in (root/'milestone1500/checks').glob('*.log.*'):
  if p.name.split('.')[0] in module_names:add(p)
 target=d/'SFT-2500-translation-review.zip';tmp=target.with_suffix('.partial')
 if target.exists():
  receiptPath=d/'package-receipt.json'
  if receiptPath.exists() and read(receiptPath)['sha256']==digest(target):return
  raise FileExistsError(target)
 if shutil.disk_usage(d).free < sum(p.stat().st_size for p in files.values())+2**30:raise RuntimeError('Insufficient archive space')
 sums=[]
 with zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED,compresslevel=3,allowZip64=True) as z:
  for key,p in sorted(files.items()):
   h=hashlib.sha256()
   with p.open('rb') as src,z.open(key,'w',force_zip64=True) as dst:
    for b in iter(lambda:src.read(1048576),b''):h.update(b);dst.write(b)
   if key in hashes:assert h.hexdigest()==hashes[key],key
   sums.append(h.hexdigest()+'  '+key)
  guide=(r/'Guide.md').read_bytes();z.writestr('README.md',guide);sums.append(hashlib.sha256(guide).hexdigest()+'  README.md')
  z.writestr('SHA256SUMS','\n'.join(sums)+'\n')
 with zipfile.ZipFile(tmp) as z:
  assert len(z.namelist())==len(sums)+1 and z.testzip() is None
 tmp.replace(target)
 write(d/'package-receipt.json',dict(archive=target.name,sha256=digest(target),manuscript_sha256=digest(frozen),members=len(sums)+1,created=datetime.now(timezone.utc).isoformat()))
if __name__=='__main__':main()
