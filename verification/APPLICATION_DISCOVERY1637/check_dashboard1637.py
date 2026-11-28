from pathlib import Path
import ast,re,json
root=Path('work/turn1064_recovery/reference/applications/discovery-SFT-v2/pure')
t=ast.parse((root/'claims_physics.py').read_text());v=next(n.value for n in t.body if isinstance(n,ast.Assign) and any(isinstance(x,ast.Name)and x.id=='CLAIMS'for x in n.targets));rows=[[ast.literal_eval(x)for x in row.elts[:4]]for row in v.elts];rows=[r for r in rows if r[1]=='E']
t=ast.parse((root/'discovery_max.py').read_text());fn=next(n for n in t.body if isinstance(n,ast.FunctionDef)and n.name=='mode_predictions');patterns=ast.literal_eval(next(n.value for n in fn.body if isinstance(n,ast.Assign)and any(isinstance(x,ast.Name)and x.id=='domain_patterns'for x in n.targets)))
fields=[];domains={}
for tag,kind,text,path in rows:
 domain=next((name for name,pat in patterns if re.match(pat,tag)),'Other');domains.setdefault(domain,[]).append(tag)
 m=re.search(r'[Ff]alsification condition[^:]*:\s*(.+?)(?:\.\s*External|\.\s*Verified|\.""|$)',text,re.DOTALL);f=m.group(1).strip()if m else '';f=re.sub(r'\s+',' ',f)
 if len(f)>200:f=f[:200]+'...'
 fields.append([tag,domain,f,'PASS'])
expected='\n'.join('\t'.join(r)for r in fields)+'\n';actual=Path('work/dashboard_fields1637.tsv').read_text();assert actual==expected,[(a,b)for a,b in zip(actual.splitlines(),expected.splitlines())if a!=b][:3]
lines=[f'# Prediction Dashboard — {len(rows)} Established Results\n','| Domain | Count | Pass | Fail |','|--------|-------|------|------|']
lines += [f'| {d} | {len(items)} | {len(items)} | 0 |'for d,items in domains.items()]
lines += [f'\n**Total: {len(rows)} PASS / 0 FAIL / 0 ERROR**\n','\n## Detailed Results\n','| # | Claim | Status |','|---|-------|--------|']
lines += [f'| {i+1} | {r[0]} | PASS |'for i,r in enumerate(rows)]
assert Path('work/predictions1637.md').read_text()=='\n'.join(lines)
lines=['# Falsification Register — Smithian Fold Theory\n','Every established result with its falsification condition extracted from the claim text.\n','| # | Claim | Falsification Condition | Status |','|---|-------|------------------------|--------|']
lines += [f'| {i+1} | {r[0]} | {r[2] or "(structural — see claim text)"} | PASS |'for i,r in enumerate(fields)]
lines += [f'\n---\n**Total: {len(rows)} results, {sum(bool(r[2])for r in fields)} with explicit falsification conditions**']
assert Path('work/falsification1637.md').read_text()=='\n'.join(lines)
result=dict(status='PASS',rows=len(rows),fields=4*len(rows),domains=len(domains),falsification_conditions=sum(bool(r[2])for r in fields),reports_byte_equal=2,original_programs_executed=False)
Path('work/dashboard_source1637.json').write_text(json.dumps(result,indent=2)+'\n');print(result)
