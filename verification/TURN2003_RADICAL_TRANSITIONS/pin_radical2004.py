from pathlib import Path
import ast,subprocess,json,hashlib
repo='/Volumes/One Touch/ernos-labs-sft-platform';commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';stage=Path('work/pinned_radical2004');stage.mkdir(exist_ok=True);cid='SFT-CHEM-RADICAL-REACTION-NETWORK-013'
def read(p):return subprocess.check_output(['git','-C',repo,'show',commit+':'+p])
tree=set(subprocess.check_output(['git','-C',repo,'ls-tree','-r','--name-only',commit]).decode().splitlines())
batch=ast.parse(read('sft/chemistry/radical_reaction_network_batch_v1.py'));authorities=next(ast.literal_eval(n.value) for n in batch.body if isinstance(n,ast.Assign) and any(getattr(t,'id','')=='AUTHORITIES' for t in n.targets))
inv=json.loads(read(authorities[5][0]));execution=read('claims/'+cid+'/execution.py');t=ast.parse(execution);fn=next(n for n in t.body if isinstance(n,ast.FunctionDef) and n.name=='build_execution');n=next(n.value for n in fn.body if isinstance(n,ast.Assign) and any(getattr(t,'id','')=='fixed' for t in n.targets));fixed=[]
for x in n.elts:
 if isinstance(x,ast.Starred):fixed += [p for p,_ in authorities]
 else:fixed.append(ast.literal_eval(x))
def paths(v):
 if isinstance(v,dict):
  for x in v.values():yield from paths(x)
 elif isinstance(v,list):
  for x in v:yield from paths(x)
 elif isinstance(v,str) and not v.startswith('sha256:') and '/' in v and len(v)<512:yield v
refs=[p for p in paths(inv) if p in tree];members=['experiments/external_sources/chemistry/snapshots/org-013-radical-network-blind-v1/members/'+r['name'] for r in inv['archive_members_in_source_order'] if r['member_type']=='file'];files=list(dict.fromkeys(p for p in fixed+refs+members if p in tree));additional=['claims/'+cid+'/independent_validator.py'];rows=[]
for p in list(dict.fromkeys(files+additional)):
 b=read(p);dst=stage/p;dst.parent.mkdir(parents=True,exist_ok=True);dst.write_bytes(b);rows.append(dict(path=p,sha256=hashlib.sha256(b).hexdigest(),bytes=len(b)))
r=dict(commit=commit,claim_id=cid,source_manifest_files=files,files=rows,method='Exact pinned execution fixed/referenced/member source ordering; all bytes obtained with git show at pinned commit');Path('work/radical2004_source_pin.json').write_text(json.dumps(r,indent=2)+'\n');print('Pinned',len(rows),'files; manifest',len(files))
