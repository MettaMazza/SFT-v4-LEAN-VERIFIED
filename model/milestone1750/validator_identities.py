"""Read pinned constructor syntax and preserve the historical adapter identity separately."""
import ast,hashlib,json
from pathlib import Path
d=Path(__file__).resolve().parent
review=d/'review'
pin=d.parent/'milestone1500/pinned'
read=lambda p:json.loads(p.read_text())
sha=lambda b:'sha256:'+hashlib.sha256(b).hexdigest()
identity=lambda v:sha(json.dumps(v,sort_keys=True,separators=(',',':')).encode())
entries=read(review/'translation-order.json')['entries']
rows={}
cases=[]
for e in entries:
 cfg=read(review/f"{e['position']}-runtime.json")
 execution,=[r['path'] for r in cfg['manifest'] if '_execution_' in r['path']]
 tree=ast.parse((pin/execution).read_text())
 call,=[n for n in ast.walk(tree) if isinstance(n,ast.Call) and ast.unparse(n.func).endswith('ExternalCommandValidator')]
 name,command,root,files=call.args
 var,=files.elts
 assert ast.unparse(root)==var.id+'.parent'
 assert ast.unparse(command.elts[1])=='str('+var.id+')'
 validator_id=ast.literal_eval(name)
 path=e['validator']
 raw=sha((pin/path).read_bytes())
 assert raw==cfg['validator_hash']
 assert {'path':path,'content_hash':raw} in cfg['runtime_inventory']
 manifest=[dict(path=Path(path).name,content_hash=raw)]
 digest=identity(manifest)
 cert=read(pin/e['certificate'])
 assert digest==cert['independent_implementation_hash'] and digest!=cfg['manifest_hash'] and validator_id.strip()
 rows[e['claim']]=dict(execution=execution,line=call.lineno,validator_id=validator_id,path=path,manifest=manifest,implementation_hash=digest,certificate_hash=cert['independent_certificate_hash'])
 args=[validator_id,path,Path(path).name,digest,cert['independent_certificate_hash']]
 cases.append(' | '+json.dumps(e['claim'])+' => pure ('+', '.join(map(json.dumps,args))+')')
(review/'validator-identities.json').write_text(json.dumps(rows,indent=2)+'\n')
(review/'validator-cases.txt').write_text('\n'.join(cases)+'\n')
