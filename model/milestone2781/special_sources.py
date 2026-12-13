"""Resolve the final heterogeneous executions from their own source-file expressions."""
from pin import *
import ast
review=root/'milestone2781/review'
def fixed(p):
 if p not in tree:
  spec=sp.check_output(repo+['ls-tree',pin,'--',p],text=True).split()
  assert len(spec)==4 and spec[1]=='blob' and spec[3]==p,p
  tree[p]=spec[2]
 return raw(p)
for row in read('historical-fidelity/assembly/dependency-order.json')['plan'][-27:]:
 k=row['id'];n=row['position']
 if (review/f'{n}-source.json').exists():continue
 f='claims/'+k+'/';cp=current(k);c=get(cp)
 reg=get(f+'registration.json');wrapper=f+c.get('execution_file','execution.py')
 t=ast.parse(raw(wrapper));module=next((s.module.replace('.','/')+'.py' for s in t.body if isinstance(s,ast.ImportFrom) and s.module.startswith('sft.openai_2026')),wrapper)
 b=ast.parse(raw(module));func=next(x for x in b.body if getattr(x,'name','')=='build_execution')
 def assigned(name,body):
  return next(x.value for x in body if isinstance(x,ast.Assign) and getattr(x.targets[0],'id','')==name)
 def path(x):
  if isinstance(x,ast.Constant):return x.value
  if isinstance(x,ast.Name):
   if x.id=='execution_file':return wrapper
   if x.id=='validator':return path(assigned('validator',func.body))
   return assigned(x.id,b.body).args[0].value
  if isinstance(x,ast.Subscript):return get(f+'source_binding_v2.json')[x.slice.value]
  if isinstance(x,ast.BinOp) and isinstance(x.op,ast.Div):
   return (f if x.left.id=='package' else '')+path(x.right)
  raise ValueError(ast.dump(x))
 items=assigned('source_files' if module==wrapper else 'files',func.body)
 paths=[path(x) for x in items.elts]
 if module!=wrapper:
  for dep in reg['dependencies']:paths.extend(['claims/'+dep+'/registration.json',current(dep)])
 manifest=[dict(path=p,content_hash=sha(fixed(p))) for p in sorted(set(paths))]
 validator=path(assigned('validator',func.body));fixed(validator)
 if identity(manifest)!=c['source_manifest_hash']:
  # Compare bytes from the commit that introduced this exact certificate.
  revision=sp.check_output(repo+['log','-1','--format=%H',pin,'--',cp],text=True).strip()
  def at(p):
   blob=sp.run(repo+['show',revision+':'+p],stdout=sp.PIPE,stderr=sp.PIPE)
   return blob.stdout if blob.returncode==0 else fixed(p)
  assert at(cp)==raw(cp)
  files={p:at(p) for p in sorted(set(paths))}
  historical=[dict(path=p,content_hash=sha(content)) for p,content in files.items()]
  if identity(historical)!=c['source_manifest_hash']:
   import itertools
   original=P.home()/'Desktop/SFT v3'
   options={}
   for path in sorted(set(paths)):
    choices=[fixed(path),files[path]]; local=original/path
    if local.is_file():choices.append(local.read_bytes())
    options[path]=list(dict.fromkeys(choices))
   lengths=[len(x) for x in options.values()]
   print(n,'paths with multiple source versions',sum(x>1 for x in lengths),flush=True)
   for values in itertools.product(*options.values()):
    historical=[dict(path=p,content_hash=sha(v)) for p,v in zip(options,values)]
    if identity(historical)==c['source_manifest_hash']:
     files=dict(zip(options,values));break
   else:
    data={p:fixed(p) for p in sorted(set(paths))}
    def try_version(replacements):
     m=[dict(path=p,content_hash=sha(replacements[p]) if p in replacements else h['content_hash']) for p,h in zip(data,manifest)]
     if identity(m)==c['source_manifest_hash']:return m
    candidates=[]
    for path,bts in data.items():
     plain=bts.replace(b'\r\n',b'\n')
     for candidate in {plain.replace(b'\n',b'\r\n'), plain.rstrip(b'\n'), plain.rstrip(b'\n')+b'\n', plain.rstrip(b'\n')+b'\n\n'}-{bts}:
      candidates.append({path:candidate})
    candidates.append({p:b.replace(b'\r\n',b'\n').replace(b'\n',b'\r\n') for p,b in data.items()})
    for candidate in candidates:
     hit=try_version(candidate)
     if hit:historical=hit;files={**data,**candidate};break
    else:
     # Diagnose path-list differences without accepting a changed list as original.
     dropped=[x['path'] for x in manifest if identity([y for y in manifest if y!=x])==c['source_manifest_hash']]
     diag=review/f'{n}-manifest-difference.json'
     diag.write_text(dump(dict(position=n,claim=k,certificate=cp,required=c['source_manifest_hash'],observed=identity(manifest),wrapper=wrapper,execution_module=module,declared_files=manifest,matching_single_omissions=dropped)))
     print(n,'unresolved; matching single omission',dropped,flush=True);continue
   revision='certificate-'+c['source_manifest_hash'].split(':')[1]
  manifest=historical
  variants={}
  for path,data in files.items():
   if data!=fixed(path):
    dest=root/'milestone2781/variants'/revision/path;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(data);variants[path]=str(dest.relative_to(root))
  assert variants
 else:revision=pin;variants={}
 dest=review/f'{n}-source.json'
 doc=dict(pin=pin,id=k,certificate=cp,execution=wrapper,implementation=module,validator=validator,manifest=manifest,source_revision=revision,selected_variants=variants)
 if dest.exists():assert read(dest)==doc
 else:dest.write_text(dump(doc))
 print(n,k,flush=True)
