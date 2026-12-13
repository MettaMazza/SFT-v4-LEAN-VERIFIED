"""Resolve archive wrappers by reproducing the certificate-selected manifest hash."""
from pin import *
import ast
out=root/'milestone2781/review'
for row in read('historical-fidelity/assembly/dependency-order.json')['plan'][1250:]:
 k=row['id'];pos=row['position'];dest=out/f'{pos}-source.json'
 if dest.exists():continue
 folder='claims/'+k+'/';cp=current(k);cert=get(cp);deps=get(folder+'registration.json')['dependencies']
 choices=[p for p in tree if p.startswith(folder+'execution') and p.endswith('.py') and '/' not in p[len(folder):]]
 matched=[]
 for wrapper in choices:
  body=ast.parse(raw(wrapper));modules=[n.module for n in body.body if isinstance(n,ast.ImportFrom) and n.module and n.module.startswith('sft.') and '_execution_' in n.module]
  if len(modules)!=1:continue
  file=modules[0].replace('.','/')+'.py';bt=ast.parse(raw(file))
  imports=[n.module.replace('.','/')+'.py' for n in bt.body if isinstance(n,ast.ImportFrom) and n.module]
  externals=[p for p in imports if '_external_v' in p];laws=[p for p in imports if '_laws_v' in p]
  if len(externals)!=1 or len(laws)!=1:continue
  ext=externals[0];constants={x.targets[0].id:ast.literal_eval(x.value) for x in ast.parse(raw(ext)).body if isinstance(x,ast.Assign) and getattr(x.targets[0],'id','') in ('REGISTRY','VECTOR','REGISTRY_HASH','VECTOR_HASH','RECONCILIATION')}
  files=[wrapper,constants['REGISTRY'],constants['VECTOR']]
  strings=[x.value for x in ast.walk(bt) if isinstance(x,ast.Constant) and isinstance(x.value,str)]
  files.extend(p for p in strings if p in tree and (p.startswith('sft/') or ('reconciliation' in p and p.startswith('census/'))))
  for dep in deps:files.extend(['claims/'+dep+'/registration.json',current(dep)])
  manifest=[dict(path=p,content_hash=sha(raw(p))) for p in sorted(set(files))]
  if identity(manifest)!=cert['source_manifest_hash']:continue
  validator,=[p for p in strings if p.startswith('generated/') and p.endswith('.py')]
  raw(validator);matched.append(dict(pin=pin,id=k,certificate=cp,execution=wrapper,validator=validator,manifest=manifest,base=laws[0].split('/')[-1].split('_laws_')[0],constants=constants))
 if len(matched)==1:
  for name in ['candidate_census','elimination_receipt','controls','empirical_validation']:get(folder+name+'.json')
  dest.write_text(dump(matched[0]));print(pos,matched[0]['execution'],flush=True)
 else:print(pos,'wrappers',choices,'matches',len(matched),flush=True)
