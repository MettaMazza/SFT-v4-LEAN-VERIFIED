"""Specialise the existing finite grammar and custody machinery from the selected sources."""
import ast,json,sys,subprocess
from pathlib import Path
dest=Path('milestone2250'); prior=Path('milestone2000');out=Path('SFT/MathematicsTranslation');pin=Path('milestone1500/pinned')
start=int(sys.argv[1]);name=sys.argv[2]
read=lambda p:json.loads(p.read_bytes())
first=read(dest/'review'/f'{start}-source.json');base=first['base'];short=base.split('_')[0];count=min(int(base[-3:]),2251-start)
end=start+count
def script(old,new,subs,run=True):
 s=(prior/old).read_text()
 for a,b in subs:
  assert a in s,(old,a)
  s=s.replace(a,b)
 p=dest/new;p.write_text(s)
 if run:subprocess.run([sys.executable,str(p)],check=True)
def lean(tag,s):
 p=out/(name+tag+'.lean')
 if p.exists():assert p.read_text()==s,p
 else:p.write_text(s)
prefix='sft/information_science/'
law=ast.parse((pin/(prefix+base+'_laws_v1.py')).read_text());functions={f.name:f for f in law.body if isinstance(f,ast.FunctionDef)}
reg=read(pin/'claims'/first['id']/'registration.json');deps=reg['dependencies']
assign_names={n.targets[0].id for n in law.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
def_name=next(k for k in ['DEFINITIONS','DEF'] if k in assign_names)
exc_name=next(k for k in ['EXCLUSIONS','EX'] if k in assign_names)
dim_name=next(k for k in ['dimensions','dims'] if k in functions)
spec_subs=[("assign['DEFINITIONS']",f"assign[{def_name!r}]"),("fn['dimensions']",f"fn[{dim_name!r}]"),("a.id=='relation'","a.id in ('rel','relation')"),("env=dict(number=n,claim_id=cid,title=title,relation=rel,statement=statement,observation=obs[n],EXCLUSIONS=ast.literal_eval(assign['EXCLUSIONS']),dependencies=deps)","env=dict(n=n,number=n,cid=cid,claim_id=cid,title=title,rel=rel,relation=rel,statement=statement,observation=obs[n],text=obs[n],EX=ast.literal_eval(assign["+repr(exc_name)+"]),EXCLUSIONS=ast.literal_eval(assign["+repr(exc_name)+"]),deps=deps,dependencies=deps)")]
script('representation_specs.py',short+'_specs.py',spec_subs+[('milestone2000/review','milestone2250/review'),('symrep_001_014',base),('Representation',name),('1987+i',str(start)+'+i'),("['SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006','SFT-INFO-QUANTUM-CORRESPONDENCE-001']",repr(deps))])
def external_inputs(b):
 m=ast.parse((pin/(prefix+b+'_external_v1.py')).read_text())
 return ({n.targets[0].id:ast.literal_eval(n.value) for n in m.body if isinstance(n,ast.Assign) and isinstance(n.value,ast.Constant)},
 next(n.value for n in ast.walk(m) if isinstance(n,ast.Constant) and isinstance(n.value,str) and n.value.startswith('Reject if')),
 next(n.value.elts[-1].value for n in ast.walk(m) if isinstance(n,ast.Assign) and getattr(n.targets[0],'id',None)=='measurements'))
a,af,am=external_inputs('symrep_001_014');b,bf,bm=external_inputs(base)
s=(out/'RepresentationExternal.lean').read_text()
for k in ['REGISTRY','VECTOR','REGISTRY_HASH','VECTOR_HASH']:s=s.replace(a[k],b[k])
s=s.replace(af,bf).replace(am,bm).replace('Representation',name).replace('SYMREP',short.upper()).replace('symrep',short)
lean('External',s)
v=ast.parse((pin/first['validator']).read_text())
fns={f.name:f for f in v.body if isinstance(f,ast.FunctionDef)}
surface=next(fns[k] for k in ['surface','generated_surface'] if k in fns)
axes=next(x.value for x in surface.body if isinstance(x,ast.Assign))
rels=ast.literal_eval(next(x.value for x in v.body if isinstance(x,ast.Assign) and getattr(x.targets[0],'id',None) in ('RELATIONS','REL')))
key=next(x.value for x in ast.walk(fns['main']) if isinstance(x,ast.Constant) and isinstance(x.value,str) and x.value.startswith('complete_') and x.value.endswith('_witness'))
s=(out/'RepresentationIndependent.lean').read_text().replace('Representation',name).replace('complete_representation_witness',key)
s=s[:s.index('def relations')]+ 'def relations : List String := '+json.dumps(rels)+'\ndef axes (relation : String) : List (String × String) := ['+', '.join('('+json.dumps(t.elts[0].value)+','+(json.dumps(t.elts[1].value) if isinstance(t.elts[1],ast.Constant) else 'relation')+')' for t in axes.elts)+']\n'+'def witness := '+name+'Reconstruction.component\n'+s[s.index('def surface'):]
if any(isinstance(x,ast.Call) and getattr(x.func,'id',None)=='witness' for x in ast.walk(fns.get('witness',surface))):
 s=s.replace('def witness := '+name+'Reconstruction.component',f'def witness (i : Nat) := (i != {len(rels)} || relations.length == {len(rels)}) && {name}Reconstruction.component i')
lean('Independent',s)
s=(out/'RepresentationExecution.lean').read_text().replace('Representation',name)
lean('Execution',s)
script('representation_lineage.py',short+'_lineage.py',[('milestone2000/review','milestone2250/review'),('500:514',f'{start-1487}:{end-1487}'),('1987',str(start)),('1986',str(start-1)),('==2000','=='+str(end-1)),('Representation',name),('representation-order',short+'-order')])
script('representation_bindings.py',short+'_bindings.py',[('milestone2000/review','milestone2250/review'),('1987,2001',f'{start},{end}')])
script('representation_record.py',short+'_record.py',[('milestone2000','milestone2250'),('symrep_001_014',base),('1987,2001',f'{start},{end}'),('1986',str(start-1)),('Representation',name),('symrep-001-014',base.replace('_','-')),('next_milestone=2000','next_milestone=2250')],False)
