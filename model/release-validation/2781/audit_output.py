"""Compare the clean Audit.lean output with every named #print axioms request."""
from collections import Counter
import hashlib,json,re
from pathlib import Path
import time

run=Path(__file__).resolve().parent
source=Path('Audit.lean')
requested=Counter(re.findall(r'^#print axioms (\S+)\s*$',source.read_text(),re.M))
assert requested
receipt=run/'results/normal-Audit.json'
while not receipt.exists():
    if (run/'normal-summary.json').exists():
        raise RuntimeError('Clean build finished without an Audit receipt')
    time.sleep(30)
record=json.loads(receipt.read_bytes())
assert record['source_sha256']==hashlib.sha256(source.read_bytes()).hexdigest()
log=Path(record['log'])
empty=Counter()
dependencies={}
for line in log.read_text().splitlines():
    m=re.fullmatch(r"'(.+)' does not depend on any axioms",line)
    if m:
        empty[m[1]]+=1
    else:
        m=re.match(r"'(.+)' depends on axioms:\s*(.*)",line)
        if m:dependencies[m[1]]=m[2]
missing=requested-empty
extra=empty-requested
out=dict(compiler_exit=record['exit'],requested=sum(requested.values()),distinct_requested=len(requested),empty_axiom_reports=sum(empty.values()),missing_or_nonempty=dict(missing),extra_empty_reports=dict(extra),reported_dependencies=dependencies,log_sha256=hashlib.sha256(log.read_bytes()).hexdigest())
out['matched']=record['exit']==0 and not (missing or extra or dependencies)
(run/'axiom-audit.json').write_text(json.dumps(out,indent=2)+'\n')
if not out['matched']:
    raise RuntimeError('See axiom-audit.json for the exact differences')
