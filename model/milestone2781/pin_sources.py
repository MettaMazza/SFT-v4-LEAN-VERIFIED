from pin import *
import ast
for row in read('historical-fidelity/assembly/dependency-order.json')['plan'][1014:1268]:
 if (root/'milestone2781/review'/f"{row['position']}-source.json").exists():continue
 k=row['id'];cp=current(k);c=get(cp);folder='claims/'+k+'/';w=folder+c.get('execution_file','execution.py')
 branch=next(n.module.split('.')[1] for n in ast.parse(raw(w)).body if isinstance(n,ast.ImportFrom) and n.module.startswith('sft.') and '_execution_' in n.module)
 mod=next(x.module for x in ast.parse(raw(w)).body if isinstance(x,ast.ImportFrom) and x.module.startswith('sft.'+branch+'.'))
 base=mod.split('.')[-1].split('_execution')[0]
 ext='sft/'+branch+'/'+base+'_external_v1.py'
 constants={x.targets[0].id:ast.literal_eval(x.value) for x in ast.parse(raw(ext)).body if isinstance(x,ast.Assign) and getattr(x.targets[0],'id','') in ('REGISTRY','VECTOR','REGISTRY_HASH','VECTOR_HASH','RECONCILIATION')}
 files=['sft/'+branch+'/generated_law.py','sft/'+branch+'/'+base+'_laws_v1.py',ext,mod.replace('.','/')+'.py',constants['REGISTRY'],constants['VECTOR'],w]
 for node in ast.walk(ast.parse(raw(mod.replace('.','/')+'.py'))):
  if isinstance(node,ast.Constant) and isinstance(node.value,str) and (node.value.startswith('sft/') and node.value.endswith('.py') or node.value.startswith('census/') and 'reconciliation' in node.value):files.append(node.value)
 for dep in get(folder+'registration.json')['dependencies']:files.extend(['claims/'+dep+'/registration.json',current(dep)])
 manifest=[dict(path=p,content_hash=sha(raw(p))) for p in sorted(set(files))]
 if identity(manifest)!=c['source_manifest_hash']:
  from itertools import product
  gp='sft/'+branch+'/generated_law.py';original=raw(gp)
  alternatives=[original.rstrip(b'\n')+b'\n'*count for count in range(1,5)]
  # Store a separate historical input only if the entire certificate manifest matches.
  for alt in alternatives:
   altmanifest=[dict(path=x['path'],content_hash=sha(alt) if x['path']==gp else x['content_hash']) for x in manifest]
   if identity(altmanifest)==c['source_manifest_hash']:
    variant=root/'milestone2781/variants'/sha(alt).split(':')[1]/gp
    variant.parent.mkdir(parents=True,exist_ok=True);variant.write_bytes(alt)
    manifest=altmanifest;break
  else:
   print('Unmatched pinned manifest',row['position'],k,flush=True);continue
 for name in ['candidate_census','elimination_receipt','controls','empirical_validation']:get(folder+name+'.json')
 validator='generated/'+branch+'/'+base+'_validator_v1.py';raw(validator)
 (root/'milestone2781/review'/f"{row['position']}-source.json").write_text(dump(dict(pin=pin,id=k,certificate=cp,execution=w,validator=validator,manifest=manifest,base=base,constants=constants)))
 print(row['position'],k,flush=True)
