from pathlib import Path
import ast,json,hashlib
r=Path(__file__).resolve().parents[1];ref=r/'reference/applications/discovery-SFT-v2/pure';expected=[]
for name in ['claims_pure','claims_emergence']:
 tree=ast.parse((ref/(name+'.py')).read_text());v=next(n.value for n in tree.body if isinstance(n,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='CLAIMS'for t in n.targets));expected +=[[ast.literal_eval(x)for x in row.elts[:4]]for row in v.elts]
p=r/'.lake/build/applications/discovery/work/foundation_registry1608.tsv';actual=p.read_bytes();assert actual==('\n'.join('\t'.join(row)for row in expected)+'\n').encode()
print('PASS',len(expected),'native rows',4*len(expected),'original source fields; no original code executed')
