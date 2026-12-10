"""Compare the Lean outputs with the pinned source fields and exact identities."""
import ast,hashlib,json,os,subprocess as sp,sys
from pathlib import Path as P
d=P(__file__).resolve().parent;os.chdir(d.parents[1])
v=json.loads((d.parent/'provenance.json').read_text())
path='sft/physics/vacuum_recurrence_work_cycle_law_v1.py'
data=sp.check_output(['git','-C','../ernos-labs-sft-platform','show',v['commit']+':'+path],stderr=sp.DEVNULL)
for b in list(v['work'].values())[:2]:
 assert any(x['path']==path and x['content_hash']=='sha256:'+hashlib.sha256(data).hexdigest() for x in b['manifest'])
tree=ast.parse(data)
fields={f.name:[ast.literal_eval(k) for k in f.body[-1].value.keys] for f in tree.body if isinstance(f,ast.FunctionDef) and isinstance(f.body[-1],ast.Return) and isinstance(f.body[-1].value,ast.Dict)}
assert set(fields)=={'recurrence_work_cycle','finite_repetition','complete_boundary_record'}
boundary=next(f for f in tree.body if isinstance(f,ast.FunctionDef) and f.name=='complete_boundary_record')
labels={node.targets[0].id:list(ast.literal_eval(node.value)) for node in boundary.body
        if isinstance(node,ast.Assign) and isinstance(node.value,ast.Tuple)}
for key,value in zip(boundary.body[-1].value.keys,boundary.body[-1].value.values):
 if isinstance(value,ast.Tuple):labels[ast.literal_eval(key)]=list(ast.literal_eval(value))
assert set(labels)=={'controller_initial','controller_final','audit_output','cyclic_subsystem','output_boundary'}
def check_labels(record):
 assert all(record[key]==value for key,value in labels.items())
check_labels(json.loads((d/'cycle.json').read_text())['complete_boundary_record'])
env=dict(os.environ,LEAN_PATH=os.environ.get('LEAN_PATH','.lake/build/lib/lean'),SFT_SMALL_CHECK='1')
def run(*args):
 return sp.run([sys.executable,str(d.parent/'slot.py'),*map(str,args)],env=env,capture_output=True)
def ok(*args):
 r=run(*args)
 if r.returncode:raise RuntimeError((r.stdout+r.stderr).decode()[:1000])
 return r.stdout
audit=ok(d/'RecordsAudit.lean')
assert audit==(d/'records-axioms.log').read_bytes()
assert len(audit.splitlines())==11 and all(x.endswith(b'does not depend on any axioms') for x in audit.splitlines())
for n in [1,2,3,4,31,256]:
 x=json.loads(ok('--run',d/'RunRecords.lean',n));assert x.keys()==fields.keys()
 for k in fields:assert set(x[k])==set(fields[k])
 w=x['recurrence_work_cycle'];s=x['finite_repetition'];b=x['complete_boundary_record']
 assert w['source']==b['source']=='admitted-Fold-recurrence'
 assert w['initial_vacuum']==w['final_vacuum']==s['final_vacuum']==b['vacuum_initial']==b['vacuum_final']==[1,2]
 assert w['outward_retained_vacuum']==w['combined_work']==[1,3] and w['recurrent_vacuum']==[2,3]
 assert w['first_work']==w['second_work']==[1,6] and w['vacuum_restored']
 assert b['work_outputs']==w['work_outputs']==[[1,6],[1,6]]
 assert s['cycle_count']==n and s['work_pairs']==[w['work_outputs']]*n and s['all_pairs_exact']
 check_labels(b)
 assert b['cyclic_subsystem_restored'] and not b['global_state_restored']
 if n==3:assert x==json.loads((d/'cycle.json').read_text())
for n in ['0','-1','true','1.5']:
 r=run('--run',d/'RunRecords.lean',n)
 assert r.returncode and b'cycle count must be a positive finite count' in r.stdout+r.stderr
print(sum(map(len,fields.values())),'source fields across three records, six positive counts, four invalid inputs, eleven clean declarations')
