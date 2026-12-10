"""Read immutable Git objects only. Recompute identities from stored bytes."""
import json,os,hashlib,subprocess
from pathlib import Path as P
os.chdir(P(__file__).resolve().parent)
r=json.loads(P('receipts.json').read_text())
rev=r['commit']
v='../../ernos-labs-sft-platform'
def git(*args):
 return subprocess.run(['git','-C',v,*args],check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE).stdout
def read(p):return git('show',rev+':'+p)
def obj(p):return json.loads(read(p))
def digest(b):return 'sha256:'+hashlib.sha256(b).hexdigest()
def identity(x):return digest(json.dumps(x,sort_keys=True,separators=(',',':')).encode())
def manifest(paths):
 return [dict(path=p,content_hash=digest(read(p))) for p in sorted(set(paths))]
def history(p):
 return git('log','--first-parent','--format=%H %aI %s',rev,'--',p).decode().splitlines()
work={};changes={}
for k,x in r['claims'].items():
 base='claims/'+k+'/'
 if 'alternate' in x:
  z=obj(base+'certificate.json')
  pair=[]
  for p in [x['alternate']['path'],x['receipt_path']]:
   e=obj(p);expected=e.pop('receipt_hash')
   assert identity(e)==expected,p
   pair.append(dict(path=p,identity=expected,history=history(p),certificate_fields={f:e[f]==z[f] for f in ('derivation_seal_hash','external_validation_hash','empirical_validation_hash') if f in z}))
  changes[k]=dict(receipts=pair,certificate_history=history(base+'certificate.json'))
 if not k.endswith(('WORK-CYCLE-096','CYCLE-BOUNDARY-097','CYCLE-PROTOCOL-003')):continue
 z=obj(base+'certificate.json');eng=k.startswith('SFT-ENG')
 wrapper=z.get('execution_file',base+'execution.py')
 files=['sft/physics/structural_constants.py',wrapper,base+'preregistration.json']
 if eng:
  files+=['sft/engineering/'+f+'.py' for f in ['novel_translation_laws_v1','vacuum_recurrence_cycle_protocol_v1','vacuum_recurrence_cycle_execution_v1']]
  validator='generated/engineering/vacuum_recurrence_cycle_protocol_validator_v1.py'
 else:
  files+=['sft/physics/vacuum_recurrence_work_cycle_'+f+'_v1.py' for f in ['law','execution']]
  validator='generated/physics/vacuum_recurrence_work_cycle_validator_v1.py'
 deps=obj(base+'registration.json')['dependencies']
 files+=['claims/'+d+'/'+f+'.json' for d in deps for f in ('registration','certificate')]
 m=manifest(files);assert identity(m)==z['source_manifest_hash'],(k,identity(m),z['source_manifest_hash'])
 vm=[dict(path=P(validator).name,content_hash=digest(read(validator)))]
 assert identity(vm)==z['independent_implementation_hash'],(k,identity(vm),z['independent_implementation_hash'])
 work[k]=dict(wrapper=wrapper,manifest=m,source_hash=identity(m),validator=validator,validator_hash=identity(vm),dependencies=deps)
P('provenance.json').write_text(json.dumps(dict(commit=rev,alternates=changes,work=work),indent=2)+'\n')
print(len(changes),len(work))
