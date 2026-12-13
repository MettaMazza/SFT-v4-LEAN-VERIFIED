"""Bind the published V3 execution separately from the later historical certificate."""
from pathlib import Path
import hashlib,json,subprocess
review=Path('milestone2781/review')
pin=Path('milestone1500/pinned')
revision=json.loads((review/'2769-source.json').read_bytes())['pin']
git=['git','-C','../ernos-labs-sft-platform']
records=[]
for i in range(2757,2769):
    d=json.loads((review/f'{i}-manifest-difference.json').read_bytes())
    for row in d['declared_files']:
        data=(pin/row['path']).read_bytes()
        assert row['content_hash']=='sha256:'+hashlib.sha256(data).hexdigest()
        blob=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
        assert blob==subprocess.check_output(git+['rev-parse',revision+':'+row['path']],stderr=subprocess.DEVNULL,text=True).strip()
    digest='sha256:'+hashlib.sha256(json.dumps(d['declared_files'],sort_keys=True,separators=(',',':')).encode()).hexdigest()
    assert digest==d['observed'] and digest!=d['required']
    records.append((i,digest))
lines=[f'import SFT.MathematicsTranslation.ObligationEntry{i}' for i,h in records]
lines+=['namespace SFT.MathematicsTranslation.PublishedReconstruction','/-- Fixed inputs from the published V3 revision. Archived certificate bindings remain available on each original entry. -/','def binding : Nat → Option ObligationExecution.Binding']
for i,h in records:lines.append(f'  | {i} => some {{ ObligationEntry{i}.binding with expectedManifest := "{h}" }}')
lines+=['  | _ => none','def execute (position : Nat) (decode : ByteArray → Except String SFT.Host.Canonical.Value)','    (files : List SFT.Chemistry.ValidationVectorV2Source.File) (authority : List String) := do','  let some b := binding position | throw "unknown reconstruction position"','  ObligationExecution.execute b decode files authority','end SFT.MathematicsTranslation.PublishedReconstruction']
Path('SFT/MathematicsTranslation/PublishedReconstruction.lean').write_text('\n'.join(lines)+'\n')
