"""Inspect the separate whole-model verification releases named in V3 publication receipts."""
import hashlib,io,json,subprocess,zipfile
from pathlib import Path
from urllib.parse import quote
d=Path('milestone2781/review')
p=Path('../ernos-labs-sft-platform/publications/lean4_verification/zenodo_receipts')
wanted={e['path'] for e in json.loads((d/'2757-manifest-difference.json').read_bytes())['declared_files']}
summary=[]
for receipt in sorted(p.rglob('lean4_whole_model_verification*.json')):
    r=json.loads(receipt.read_bytes())
    for e in r['files']:
        name=e['filename']
        if not name.endswith('.zip'): continue
        url=f"https://zenodo.org/records/{r['record_id']}/files/{quote(name)}?download=1"
        response=subprocess.run(['curl','-fsSL','--connect-timeout','12','--max-time','45',url],capture_output=True)
        if response.returncode:
            summary.append(dict(url=url,error=response.stderr.decode()[:350]))
            continue
        zipped=response.stdout
        assert len(zipped)==e['bytes'] and 'md5:'+hashlib.md5(zipped).hexdigest()==e['checksum']
        with zipfile.ZipFile(io.BytesIO(zipped)) as contents:
            versions={}
            for entry in contents.namelist():
                match=next((k for k in wanted if entry==k or entry.endswith('/'+k)),None)
                if not match:continue
                data=contents.read(entry);h=hashlib.sha256(data).hexdigest()
                versions[match]=h
                if data!=(Path('milestone1500/pinned')/match).read_bytes():
                    dest=Path('milestone2781/variants')/r['version']/match
                    dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(data)
            summary.append(dict(url=url,checksum=e['checksum'],files=len(contents.namelist()),overlap=versions))
(d/'whole-model-release-sources.json').write_text(json.dumps(summary,indent=2)+'\n')
print(summary)
