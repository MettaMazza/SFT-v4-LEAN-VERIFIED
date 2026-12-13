from pathlib import Path
import ast,subprocess,json,hashlib,shutil
w=Path('work');stage=w/'pinned_retrosynthetic2011';stage.mkdir(exist_ok=True);repo='/Volumes/One Touch/ernos-labs-sft-platform';commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';cid='SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016'
def read(p):return subprocess.check_output(['git','-C',repo,'show',commit+':'+p])
env={}
def val(n):
 if isinstance(n,ast.Name):return env[n.id]
 if isinstance(n,(ast.Tuple,ast.List)):return tuple(val(x) for x in n.elts)
 return ast.literal_eval(n)
for n in ast.parse(read('sft/chemistry/retrosynthetic_reconstruction_batch_v1.py')).body:
 if isinstance(n,ast.Assign):
  try:env[n.targets[0].id]=val(n.value)
  except (ValueError,KeyError,AttributeError,TypeError):pass
authorities=env['AUTHORITIES'];t=ast.parse(read('claims/'+cid+'/execution.py'));fn=next(n for n in t.body if isinstance(n,ast.FunctionDef) and n.name=='build_execution');fixed=next(n.value for n in fn.body if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='fixed');files=[]
for x in fixed.elts:files.extend([p for p,_ in authorities] if isinstance(x,ast.Starred) else [ast.literal_eval(x)])
files=list(dict.fromkeys(files));rows=[]
for p in files+['claims/'+cid+'/independent_validator.py']:
 b=read(p);dst=stage/p;dst.parent.mkdir(parents=True,exist_ok=True);dst.write_bytes(b);rows.append(dict(path=p,bytes=len(b),sha256=hashlib.sha256(b).hexdigest()));runtime=w/'v3-runtime500'/p
 if runtime.exists():assert runtime.read_bytes()==b,p
 else:runtime.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(dst,runtime)
for p in ['census','receipts/engine/model_admitted']:
 dst=stage/p;dst.parent.mkdir(exist_ok=True,parents=True)
 if not dst.exists():dst.symlink_to((w/'pinned_radical2004'/p).resolve(),target_is_directory=True)
r=dict(commit=commit,claim_id=cid,source_manifest_files=files,files=rows,authorities=authorities);(w/'retrosynthetic2011_source_pin.json').write_text(json.dumps(r,indent=2)+'\n');print('Pinned',len(rows),'files;manifest',len(files),flush=True)
