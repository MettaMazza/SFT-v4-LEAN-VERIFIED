"""Freeze the cumulative paper and assemble the local review archive from retained evidence."""
from pathlib import Path
from review_index import navigation
import datetime,hashlib,json,os,re,shutil,zipfile
d=Path(__file__).resolve().parent
root=d.parent
review=d/'review'
old=root/'milestone1500'
pin=old/'pinned'
checks=old/'checks'
read=lambda p:json.loads(p.read_text())
def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()
def save(p,v):
 tmp=p.with_suffix('.pending')
 tmp.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n')
 tmp.replace(p)
def main(corrected=False):
 state=read(root/'CONTINUATION_STATE.json')['translation_cursor']
 assert state['position']==1750 and state['next_position']==1751
 index=read(review/'translation-order.json')
 entries=index['entries']
 assert [e['position'] for e in entries]==list(range(1501,1751))
 files={};expected={}
 def add(p,sha=None):
  p=Path(p);key=p.relative_to(root).as_posix()
  if not p.is_file() or '..' in p.parts:raise FileNotFoundError(p)
  files[key]=p
  if sha:
   sha=sha.removeprefix('sha256:')
   assert expected.setdefault(key,sha)==sha,key
 seen=set()
 def imports(p):
  if p in seen:return
  seen.add(p);add(p)
  for m in re.findall(r'(?m)^\s*(?:public\s+)?import\s+(SFT(?:\.[A-Za-z0-9_]+)+)',p.read_text()):
   imports(root/(m.replace('.','/')+'.lean'))
 def receipt(p,h=None):
  add(p,h)
  a=read(p)
  if p==d/'1693-import-recovery.json':
   add(root/a['source_path'],a['source']);imports(root/a['source_path'])
   add(root/a['object_path'],a['object'])
   return
  if p==d/'grammar-recovery.json':
   add(root/'SFT/Materials/CrysPairDistributionEntryGrammar.lean',a['source'])
   return
  assert a['exit']==0,p
  src=root/a['spec']['src'];add(src,a['spec']['source']);imports(src)
  add(p.with_suffix('.log'),a['log'])
 receipt(checks/'CombComplementCodes.json')
 receipt(checks/'CombRamseyFaces.json')
 receipt(checks/'CombRamseyObservation.json')
 receipt(checks/'CombRamseyPredecessor.json')
 add(review/'1729-resource-attempt.lean')
 add(d/'ramsey-resource-attempt.log')
 receipt(checks/'CombPartitionTransport.json')
 receipt(checks/'GraphWitnessSupport.json')
 receipt(checks/'GraphFiniteIncidences.json')
 add(review/'1725-scalar-attempt.lean','78015fe47a81e8bc9b350014725d763d46505c87c7ca966d1221f4dfbd04ea0d')
 add(d/'antichain-scalar-attempt.log')
 receipt(checks/'CombAntichainMaximum.json')
 receipt(checks/'CombObservationBridges.json')
 add(review/'1725-direct-congruence.lean')
 add(d/'antichain-direct-congruence.log')
 receipt(checks/'CombAverageSupport.json')
 receipt(checks/'CombFanoIncidence.json')
 receipt(checks/'CombExtremalFoldAgreement.json')
 add(review/'1725-first-attempt.lean','cb52e80b8dcc084647d093c826669ab68e0fe169a352859b5d8fd8e6dd74468e')
 receipt(checks/'CombExtremalMaskIdentity.json')
 receipt(checks/'CombExtremalFamilies.json')
 receipt(checks/'CombExtremalCorrespondence.json')
 receipt(checks/'CombExtremalWitnessRetention.json')
 receipt(checks/'Review1750Run.json')
 paper=root/'ZENODO_PAPER_DRAFT.txt'
 body=paper.read_text()
 assert body.count('Working manuscript through translation position 1,750 of 2,781')==1
 if corrected:
  receipt(checks/'GraphCutAccountingAudit.json')
  add(d/'GRAPH-003-audit.md')
 frozen=d/('SFT-1750-corrected-manuscript.txt' if corrected else 'SFT-1750-cumulative-manuscript.txt')
 if not frozen.exists():frozen.write_text(body)
 assert frozen.read_text()==body
 add(frozen)
 for p in [root/'lean-toolchain',root/'COVERAGE.json',root/'CONTINUATION_STATE.json',review/'Guide.md',review/'translation-order.json',old/'SFT-1500-translation-review.zip',old/'package-receipt.json',root/'publication/editions/0.7/PUBLICATION_RECEIPT.json',root/'historical-fidelity/assembly/dependency-order.json',root/'historical-fidelity/assembly/earlier-links.json']:add(p)
 for name in ['lakefile.toml','lakefile.lean','lake-manifest.json','reference/CORRESPONDENCE.json']:
  if (root/name).is_file():add(root/name)
 for p in (old/'earlier').rglob('*.json'):
  if not p.name.startswith('.'):add(p)
 earlier=review/'earlier-evidence.json';add(earlier)
 prior=review/'earlier-receipt-files.json';add(prior)
 for path,h in read(prior).items():add(pin/path,h)
 for claim in read(earlier)['claims'].values():
  add(root/claim['completion_evidence'])
  for module in claim['lean_modules']:add(root/module)
 for script in ['earlier_evidence.py','retain_prior.py','runtime_inventory.py']:add(d/script)
 for name in ['historical-outcomes.json','family-history.json','protected-inputs.json','engine-boundaries.json']:
  indexFile=review/name;add(indexFile)
  for path,h in read(indexFile)['files'].items():add(pin/path,h)
 add(review/'target-identities.json')
 add(review/'validator-identities.json');add(d/'validator_identities.py')
 predecessor=review/'graph-predecessor.json';add(predecessor)
 a=read(predecessor);add(pin/a['path'],a['hash'])
 for j,e in enumerate(entries):
  n=e['position'];p=d/f'{n}.json';add(p);a=read(p)
  assert a['claim']==e['claim'] and a['position']==n and a['section']==n+261
  assert a['next']==(entries[j+1]['claim'] if j+1<len(entries) else state['next'])
  add(root/a['manifest']);add(review/f'{n}-lineage.json')
  for f,h in a['compiled'].items():receipt(root/f,h)
  cfg=review/f'{n}-runtime.json';add(cfg);v=read(cfg)
  assert v['id']==e['claim']
  for row in v['manifest']+v['runtime_inventory']:add(pin/row['path'],row['content_hash'])
  cp=pin/e['certificate'];add(cp)
  for name in ['registration','candidate_census','elimination_receipt','controls','empirical_validation']:add(cp.parent/(name+'.json'))
  if n>=1691:add(review/f'{n}-source.json')
  for key in ('source','validator','certificate'):add(pin/e[key])
 for p in [d/'package.py',d/'compile_review.py',d/'review_index.py',d/'electrical-before-add-zero.log',d/'ceramic-before-rfl.log',d/'responsive-before-length.log',d/'wetting-before-bind.log',d/'process-window-before-reduction.log',d/'source-assembly-before-seal-name.log',d/'arithmetic-001-before-status.log',d/'1693-controller-stop.log',d/'factorization-before-reduction.log',d/'word-count-before-map.log',d/'antichain-first-attempt.log']:add(p)
 nav=review/'EntryIndex.md'
 nav.write_text(navigation(entries,body,files))
 add(nav)
 snapshot=d/('TIMELINE-through-1750-corrected.txt' if corrected else 'TIMELINE-through-1750.txt')
 if not snapshot.exists():shutil.copyfile(root/'TIMELINE.txt',snapshot)
 add(snapshot)
 summary=dict(translation_position=1750,scientific_registrations=read(root/'COVERAGE.json')['summary']['fully_reconstructed_claims'],next=state['next'],previous_edition='10.5281/zenodo.25056363',scope='Local cumulative manuscript and source translation review. Historical measurements retained.',indirect_import_evidence=[1501,1693])
 save(review/'translation-state.json',summary);add(review/'translation-state.json')
 target=d/('SFT-1750-corrected-review.zip' if corrected else 'SFT-1750-translation-review.zip');tmp=target.with_suffix('.partial')
 assert not target.exists()
 if shutil.disk_usage(d).free < sum(p.stat().st_size for p in files.values())+2**30:raise RuntimeError('Insufficient archive space')
 sums=[]
 with zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED,compresslevel=3,allowZip64=True) as z:
  for key,p in sorted(files.items()):
   h=hashlib.sha256()
   with p.open('rb') as src,z.open(key,'w',force_zip64=True) as dst:
    for b in iter(lambda:src.read(1<<20),b''):h.update(b);dst.write(b)
   if key in expected:assert h.hexdigest()==expected[key],key
   sums.append(h.hexdigest()+'  '+key)
  guide=('# Review navigation\n\n[Open the entry index](milestone1750/review/EntryIndex.md)\n\n'+(review/'Guide.md').read_text()).encode();z.writestr('README.md',guide)
  sums.append(hashlib.sha256(guide).hexdigest()+'  README.md')
  z.writestr('SHA256SUMS','\n'.join(sums)+'\n')
 with zipfile.ZipFile(tmp) as z:
  assert len(z.namelist())==len(sums)+1
  assert z.testzip() is None
 tmp.replace(target)
 save(d/('corrected-package-receipt.json' if corrected else 'package-receipt.json'),dict(archive=target.name,sha256=digest(target),manuscript_sha256=digest(frozen),members=len(sums)+1,created=datetime.datetime.now(datetime.timezone.utc).isoformat()))
if __name__=='__main__':
 import sys
 main('--corrected' in sys.argv)
