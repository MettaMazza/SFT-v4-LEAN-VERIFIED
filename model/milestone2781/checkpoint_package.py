"""Package the ordered frontier, separately checked components and original source exceptions."""
from pathlib import Path
import hashlib,json,re,zipfile
from collections import defaultdict
from functools import lru_cache
from datetime import datetime,timezone
d=Path('milestone2781');review=d/'review';pin=Path('milestone1500/pinned');checks=Path('milestone1500/checks')
def read(p):return json.loads(p.read_bytes())
files=set();walked=set()
def add(p):
    assert p.is_file(),p
    files.add(p)
def lean(p):
    if p in walked:return
    walked.add(p);add(p)
    for m in re.findall(r'(?m)^\s*(?:public\s+)?import\s+(SFT(?:\.[A-Za-z0-9_]+)+)',p.read_text()):
        lean(Path(m.replace('.','/')+'.lean'))
def digest(p):
    h=hashlib.sha256()
    with p.open('rb') as r:
        for b in iter(lambda:r.read(1024*1024),b''):h.update(b)
    return h.hexdigest()
logs=defaultdict(list)
for f in checks.iterdir():
    if not f.name.startswith(".") and ".log" in f.name:logs[f.name.split(".",1)[0]].append(f)
@lru_cache(None)
def receipt(p,expected=None):
    selected=p
    if expected and digest(p)!=expected:
        old=p.with_name(p.name+'.'+expected)
        assert old.is_file() and digest(old)==expected,(p,expected)
        add(old);selected=old
    else:add(p)
    data=read(selected)
    src=Path(data['spec']['src']);lean(src)
    for log in logs[p.stem]:
        if not log.name.startswith('.'):add(log)
pos=read(Path('CONTINUATION_STATE.json'))['translation_cursor']['position']
assert pos in (2756,2781) and (checks/'FinalQuantumReview.json').exists()
for i in range(2501,2782):
    meta=review/f'{i}-source.json'
    if meta.exists():
        doc=read(meta);rows=doc['manifest'];variants=doc.get('selected_variants',{})
        add(pin/doc['certificate']);add(pin/doc['validator'])
    else:
        doc=read(review/f'{i}-manifest-difference.json');rows=doc['declared_files'];variants={}
    for row in rows:
        path=row['path'];f=Path(variants[path]) if path in variants else pin/path
        if not f.exists():f=d/'variants'/row['content_hash'].split(':')[-1]/path
        add(f)
    runtime=review/f'{i}-runtime.json'
    if runtime.exists():
        for q in read(runtime)['runtime_inventory']:add(pin/q['path'])
    if i<=pos:
        p=d/f'{i}.json';add(p)
        for q,h in read(p)['compiled'].items():receipt(Path(q),h)
for e in read(review/'remaining-components.json'):receipt(Path(e['compiler_receipt']))
receipt(checks/'FinalQuantumReview.json')
for p in list(walked):
    check=checks/(p.stem+'.json')
    if check.is_file():add(check)
for p in read(review/'historical-outcomes.json')['files']:add(pin/p)
for p in review.iterdir():
    if p.is_file() and not p.name.startswith('.'):add(p)
for p in d.iterdir():
    if p.suffix in ('.py','.prefix','.cases','.txt') and not p.name.startswith('.'):add(p)
for q in ['COVERAGE.json','CONTINUATION_STATE.json','ZENODO_PAPER_DRAFT.txt','TIMELINE.txt','AGENTS.md','lean-toolchain','historical-fidelity/assembly/dependency-order.json','historical-fidelity/assembly/earlier-links.json','historical-fidelity/slot.py','milestone2500/package-receipt.json']:
    add(Path(q))
prior=read(Path('milestone2500/package-receipt.json'));add(Path('milestone2500')/prior['archive'])
target=d/('SFT-2781-translation-review.zip' if pos==2781 else 'SFT-2756-source-correspondence-checkpoint.zip')
tmp=target.with_suffix('.partial')
with zipfile.ZipFile(tmp,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=2,allowZip64=True) as z:
    hashes=[]
    for p in sorted(files):
        h=hashlib.sha256()
        with p.open('rb') as r,z.open(str(p),'w',force_zip64=True) as w:
            for b in iter(lambda:r.read(1048576),b''):w.write(b);h.update(b)
        hashes.append(h.hexdigest()+'  '+str(p))
    z.writestr('SHA256SUMS','\n'.join(hashes)+'\n')
with zipfile.ZipFile(tmp) as z:assert len(z.infolist())==len(files)+1 and z.testzip() is None
tmp.replace(target)
(d/('package-receipt.json' if pos==2781 else 'checkpoint-receipt.json')).write_text(json.dumps(dict(archive=target.name,sha256=digest(target),entries=len(files)+1,registered=pos,next_position=None if pos==2781 else 2757,source_manifest_differences=list(range(2757,2769)),created=datetime.now(timezone.utc).isoformat()),indent=2)+'\n')
