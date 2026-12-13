"""Archive the precise build inputs for the final 2,781-claim check."""
import hashlib
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile
run=Path(__file__).resolve().parent
inventory=json.loads((run/'module-inventory.json').read_bytes())
claims=json.loads((run/'claim-source-map.json').read_bytes())
sources={m['source']:m['sha256'] for m in inventory.values()}
for n in claims['outside_primary_build']+['lakefile.toml','lean-toolchain','lake-manifest.json']:
    sources[n]=hashlib.sha256(Path(n).read_bytes()).hexdigest()
assert all(n in sources for paths in claims['claims'].values() for n in paths)
dst=run/'SFT-2781-Lean-build-sources.zip'
tmp=dst.with_suffix('.tmp')
with ZipFile(tmp,'w',ZIP_DEFLATED,compresslevel=3) as z:
    for n,expected in sorted(sources.items()):
        b=Path(n).read_bytes()
        assert hashlib.sha256(b).hexdigest()==expected,n
        z.writestr(n,b)
    for n in ['module-inventory.json','claim-source-map.json','full_build.py','registered_checks.py','paranoid.py']:
        z.write(run/n,'release-validation/2781/'+n)
    z.writestr('SHA256SUMS',''.join(h+'  '+n+'\n' for n,h in sorted(sources.items())))
with ZipFile(tmp) as z:
    assert z.testzip() is None
tmp.replace(dst)
h=hashlib.sha256()
with dst.open('rb') as f:
    for block in iter(lambda:f.read(2**20),b''):
        h.update(block)
(run/'source-archive.json').write_text(json.dumps(dict(file=dst.name,sha256=h.hexdigest(),bytes=dst.stat().st_size,source_and_toolchain_files=len(sources),claims=len(claims['claims'])),indent=2)+'\n')
