"""Verify the two DOI objects and compare whole-file identities to the 69 exhibits."""
import json,hashlib,zipfile,sys,subprocess
from pathlib import Path as P
root=P(__file__).resolve().parent
b=json.loads((root/'bindings.json').read_text())
entries=json.loads(subprocess.check_output(['git','-C',root/'../../ernos-labs-sft-platform','show',b['v3']+':prior-work-ledger/manifest.json'],stderr=subprocess.DEVNULL))['entries']
archive,paper=map(P,sys.argv[1:3])
sha=lambda data:hashlib.sha256(data).hexdigest()
assert sha(archive.read_bytes())==entries[0]['published_archive_sha256']
assert sha(paper.read_bytes())==entries[2]['artifacts'][0]['sha256']
with zipfile.ZipFile(archive) as z:
 files={p.split('/',1)[1]:sha(z.read(p)) for p in z.namelist() if not p.endswith('/')}
for x in entries[0]['artifacts']:assert files[x['path']]==x['sha256']
hashes=set(files.values())|{sha(paper.read_bytes())}
out=dict(archive_doi=entries[0]['doi'],archive_sha256=sha(archive.read_bytes()),members=len(files),paper_doi=entries[2]['doi'],paper_sha256=sha(paper.read_bytes()),identical_exhibits=[p for p,h in b['originals'].items() if h in hashes],extended_matches=[x['path'] for x in entries[3]['artifacts'] if x['sha256'] in hashes])
(root/'publications.json').write_text(json.dumps(out,indent=2)+'\n')
print(len(out['identical_exhibits']),out['extended_matches'])
