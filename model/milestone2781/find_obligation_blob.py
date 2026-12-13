"""Look for the exact earlier Lean file in local Git objects, including dangling objects."""
import hashlib
import json
from pathlib import Path
import subprocess

repo=['git','-C','../ernos-labs-sft-platform']
review=Path('milestone2781/review')
report=json.loads((review/'existing-oai-lean-reports.json').read_bytes())
target=next(x for x in report[0]['modules'] if not x['identical'])
digest=target['recorded'].split(':')[1]
command=repo+['cat-file','--batch-all-objects','--unordered','--batch-check=%(objectname) %(objecttype) %(objectsize)']
hits=[]
count=0
with subprocess.Popen(command,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL) as inventory, subprocess.Popen(repo+['cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL) as reader:
    for row in inventory.stdout:
        oid,kind,size=row.split()
        if kind!=b'blob' or not 2048 <= int(size) <= 24*1024:continue
        reader.stdin.write(oid+b'\n');reader.stdin.flush()
        header=reader.stdout.readline().split()
        assert header[:2]==[oid,kind] and header[2]==size
        blob=reader.stdout.read(int(size))
        assert reader.stdout.read(1)==b'\n'
        if b'namespace SFTValidation.OpenAI2026.Obligations' not in blob:continue
        count+=1
        for lineEnding,variant in [('stored',blob),('crlf',blob.replace(b'\r\n',b'\n').replace(b'\n',b'\r\n'))]:
            if hashlib.sha256(variant).hexdigest()==digest:
                destination=review/'recovered-obligations'/target['path']
                destination.parent.mkdir(parents=True,exist_ok=True)
                destination.write_bytes(variant)
                hits.append({'git_blob':oid.decode(),'conversion':lineEnding,'bytes':str(destination)})
    reader.stdin.close()
    assert reader.wait()==0 and inventory.wait()==0
(review/'obligation-blob-search.json').write_text(json.dumps({'target':target['recorded'],'candidate_size_range':[2048,24576],'distinct_module_blobs_examined':count,'exact_matches':hits},indent=2)+'\n')
