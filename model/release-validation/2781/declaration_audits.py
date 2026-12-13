"""Check each additional declaration named explicitly in the scientific register."""
import json,re,time
from pathlib import Path
from collections import Counter
from full_build import store
from paranoid import guarded,lean,digest

run=Path(__file__).resolve().parent
dest=run/'declaration-audits'
dest.mkdir(exist_ok=True)
rows=json.loads((run/'registration-audit-names.json').read_bytes())
seen={line.split()[-1] for line in Path('Audit.lean').read_text().splitlines() if line.startswith('#print axioms ')}
inv=json.loads((run/'module-inventory.json').read_bytes())
by_path={v['source']:m for m,v in inv.items()}
todo=[]
for claim,row in rows.items():
    names=list(dict.fromkeys(n for n in row['names'] if n not in seen))
    if not names:continue
    for n in names:
        assert len(n.split())==1 and not n.startswith('#'),n
    seen.update(names)
    deps=[by_path[p] for p in row['modules']]
    assert deps
    text=''.join('import '+m+'\n' for m in deps)+''.join('#print axioms '+n+'\n' for n in names)
    source=dest/(claim+'.lean')
    source.write_text(text)
    todo.append(dict(claim=claim,source=str(source),imports=deps,count=len(names),registration=row['source']))
store(dest/'plan.json',todo)
done=set()
while todo:
    before=len(todo)
    for row in todo.copy():
        claim=row['claim']
        receipt=dest/(claim+'.json')
        if receipt.exists():
            existing=json.loads(receipt.read_bytes())
            if existing.get('source_sha256')==digest(Path(row['source'])) and existing.get('matched'):
                todo.remove(row);continue
        for m in set(row['imports'])-done:
            file=run/'results'/('normal-'+m+'.json')
            if file.exists() and json.loads(file.read_bytes())['exit']==0:
                done.add(m)
        if not set(row['imports'])<=done:continue
        source=Path(row['source']);out=dest/(claim+'.out')
        code=guarded([lean,'-j1','-M32768',source],out,dest/(claim+'.err'))
        wanted=Counter(re.findall(r'^#print axioms (\S+)$',source.read_text(),re.M))
        found=Counter(re.findall(r"^'(.+)' does not depend on any axioms$",out.read_text(),re.M))
        matched=code==0 and found==wanted
        store(receipt,dict(claim=claim,source_sha256=digest(source),expected=len(wanted),empty=sum(found.values()),exit=code,matched=matched,missing=dict(wanted-found),unexpected=dict(found-wanted),output_sha256=digest(out)))
        print(claim,len(wanted),code,matched,flush=True)
        todo.remove(row)
    if len(todo)==before:
        if (run/'normal-summary.json').exists():raise RuntimeError('Remaining imports unavailable')
        time.sleep(30)
