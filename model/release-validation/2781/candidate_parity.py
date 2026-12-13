"""Compare the complete Parity.lean output with the pinned V3 candidates, in order."""
from collections import defaultdict
import hashlib,json,re,subprocess,time
from pathlib import Path
from full_build import store
from paranoid import cache,digest,guarded,lean

run=Path(__file__).resolve().parent
dest=run/'candidate-parity'
dest.mkdir(exist_ok=True)
config=json.loads(Path('reference/SOURCE.json').read_bytes())
cor=json.loads(Path('reference/CORRESPONDENCE.json').read_bytes())
assert config['commit']==cor['source_commit']
lookup=defaultdict(set)
for group in ('modules','evidence_modules'):
    for r in cor[group]:
        lookup[r.get('module',r.get('lean_module'))].add(r.get('v3_claim'))
source=Path('Parity.lean')
s=source.read_text()
loops=re.findall(r'for c in ([\w.]+)\.candidates do\s+IO\.println \("([^"]+)\\t"',s)
assert len(loops)==s.count('for c in ')==s.count('IO.println')
source_dir=config['local_source']
pin=config['commit']
batch=subprocess.Popen(['git','-C',source_dir,'cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
def read(path):
    batch.stdin.write((pin+':'+path+'\n').encode());batch.stdin.flush()
    oid,kind,size=batch.stdout.readline().split()
    assert kind==b'blob'
    data=batch.stdout.read(int(size))
    assert batch.stdout.read(1)==b'\n'
    return json.loads(data),oid.decode()

expected=cache/'v3-candidate-parity.tsv'
rows=[]
with expected.open('wb') as out:
    for mod,label in loops:
        claim,=lookup[mod.replace('.','/')+'.lean']
        base='claims/'+claim+'/'
        census,census_blob=read(base+'candidate_census.json')
        decisions,decision_blob=read(base+'elimination_receipt.json')
        by_id={r['candidate_id']:r for r in decisions['decisions']}
        assert len(by_id)==len(decisions['decisions']) and set(by_id)=={c['candidate_id'] for c in census['candidates']}
        for c in census['candidates']:
            d=by_id[c['candidate_id']]
            out.write(('\t'.join([label,c['candidate_id'],str(d['survives']).lower(),c['exact_form'],d['reason']])+'\n').encode())
        rows.append(dict(module=mod,claim=claim,candidates=len(by_id),census_git_blob=census_blob,decisions_git_blob=decision_blob))
batch.stdin.close();assert batch.wait()==0
store(dest/'reference.json',dict(claim_rows=rows,source_pin=pin,expected_sha256=digest(expected),total_candidates=sum(r['candidates'] for r in rows)))
receipt=run/'results/normal-Parity.json'
while not receipt.exists():
    if (run/'normal-summary.json').exists():raise RuntimeError('Parity did not compile in the clean build')
    time.sleep(30)
assert json.loads(receipt.read_bytes())['exit']==0
actual=cache/'lean-candidate-parity.tsv'
code=guarded([lean,'-j1','-M32768','--run',source],actual,dest/'lean.err')
store(dest/'result.json',dict(exit=code,actual_sha256=digest(actual),expected_sha256=digest(expected),matches=code==0 and digest(actual)==digest(expected),modules=len(rows),candidates=sum(r['candidates'] for r in rows)))
