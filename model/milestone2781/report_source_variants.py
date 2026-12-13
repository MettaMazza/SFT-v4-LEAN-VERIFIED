"""Check whether the report-bound module predated an added block or optional print commands."""
from pathlib import Path
import hashlib,json,itertools
root=Path('milestone1500/pinned')
rel='generated/lean4_validation/SFTValidation/OpenAI2026/Obligations.lean'
expected=json.loads((root/'generated/lean4_validation/reports/openai_2026_obligations_lean4.json').read_bytes())['module_hashes'][rel]
original=(root/rel).read_bytes(); lines=original.splitlines(keepends=True)
target=bytes.fromhex(expected.split(':')[1]);tested=0;found=None
def attempt(b):
    global tested,found
    tested+=1
    if hashlib.sha256(b).digest()==target:
        found=b
for n in range(len(lines)):
    for k in range(n+1,len(lines)+1):
        attempt(b''.join(lines[:n]+lines[k:]))
start=next(i for i,line in enumerate(lines) if line.startswith(b'#print'))
body=b''.join(lines[:start])
for subset in itertools.product((False,True),repeat=len(lines)-start):
    attempt(body+b''.join(s for s,flag in zip(lines[start:],subset) if flag))
if found is not None:
    dest=Path('milestone2781/variants')/target.hex()/rel
    dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(found)
out=dict(report_bound_sha256=expected,tests=tested,matched=found is not None,scope='A contiguous added block, or optional trailing axiom print directives.')
Path('milestone2781/review/report-source-variants.json').write_text(json.dumps(out,indent=2)+'\n')
print(out)
