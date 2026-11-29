from pathlib import Path
import ast,json,subprocess,hashlib
w=Path('work');runtime=w/'v3-runtime500';stage=w/'pinned_pericyclic1942';repo='/Volumes/One Touch/ernos-labs-sft-platform';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';cid='SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012'
def read(p):return subprocess.check_output(['git','-C',repo,'show',pin+':'+p])
batch=read('sft/chemistry/pericyclic_reaction_batch_v1.py');t=ast.parse(batch);authorities=next(ast.literal_eval(x.value)for x in t.body if isinstance(x,ast.Assign)and any(isinstance(n,ast.Name)and n.id=='AUTHORITIES'for n in x.targets))
inventory=json.loads(read(authorities[5][0]));tree=set(subprocess.check_output(['git','-C',repo,'ls-tree','-r','--name-only',pin],text=True).splitlines())
def paths(x):
 if isinstance(x,dict):
  for v in x.values():yield from paths(v)
 elif isinstance(x,list):
  for v in x:yield from paths(v)
 elif isinstance(x,str)and not x.startswith('sha256:')and '/'in x and len(x)<512 and x in tree:yield x
fixed=['sft/chemistry/addition_reaction_law_v1.py','sft/chemistry/pericyclic_reaction_law_v1.py','sft/chemistry/pericyclic_reaction_batch_v1.py','sft/chemistry/pericyclic_reaction_validation_v1.py','sft/chemistry/generated_law.py','sft/chemistry/generated_observational_law.py','sft/physics/generated_empirical_law.py']+[p for p,h in authorities]+['claims/'+cid+'/execution.py']
members=['experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/members/'+x['name']for x in inventory['archive_members_in_source_order']if x['member_type']=='file']
source=list(dict.fromkeys(fixed+list(paths(inventory))+members));allpaths=source+['claims/'+cid+'/independent_validator.py'];rows=[]
for rel in allpaths:
 data=read(rel);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(data);rows.append(dict(path=rel,bytes=len(data),sha256=hashlib.sha256(data).hexdigest()))
(w/'pericyclic1942_source_pin.json').write_text(json.dumps(dict(commit=pin,files=rows,source_manifest_files=source),indent=2)+'\n')
print('Pinned',len(rows),'source files;',sum(x['bytes']for x in rows),'bytes; no original empirical replay run',flush=True)
