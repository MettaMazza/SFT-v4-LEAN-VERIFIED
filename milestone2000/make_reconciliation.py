"""Specialize the shared eight-axis implementation from the pinned family sources."""
import ast,json,sys,subprocess
from pathlib import Path
d=Path('milestone2000'); start=int(sys.argv[1]); family=sys.argv[2]
load=lambda p:json.loads(Path(p).read_text())
first=load(d/'review'/f'{start}-source.json');base=first['base'];short,_,end=base.split('_');count=int(end)
src=Path('milestone1500/pinned')
law=ast.parse((src/f'sft/mathematics/{base}_laws_v1.py').read_text())
make=next(n for n in law.body if getattr(n,'name','')=='make')
deps=ast.literal_eval(next(n.value.left for n in make.body if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='deps'))
assert list(deps)==load(src/'claims'/first['id']/'registration.json')['dependencies']
def replace(s,subs):
 for a,b in subs:
  assert a in s,a
  s=s.replace(a,b)
 return s
def write(name,s):
 p=d/(short+'_'+name+'.py');p.write_text(s);return p
common=[('Algebra',family),('alg_001_016',base),('1759',str(start))]
spec=write('specs',replace((d/'algebra_specs.py').read_text(),common+[
 (" deps=['SFT-MATH-LINEAR-MAP-COMPOSITION-002','SFT-MATH-ARITH-CONGRUENCE-010']",f' deps={list(deps)!r}')]))
ext=ast.parse((src/f'sft/mathematics/{base}_external_v1.py').read_text())
val=ast.parse((src/first['validator']).read_text())
strings=lambda t:{n.value for n in ast.walk(t) if isinstance(n,ast.Constant) and isinstance(n.value,str)}
m=next(n.value.elts[-1].value for n in ast.walk(ext) if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='measurements')
doc=next(n for n in ext.body if getattr(n,'name','')=='document')
label=next(s for s in strings(doc) if s.endswith('-observation') and not s.startswith('-'))
observer=next(s for s in strings(ext) if s.startswith('mathematics-') and s.endswith('-observer-v1'))
key=next(s for s in strings(val) if s.startswith('complete_') and s.endswith('_witness'))
s=(d/'algebra_execution.py').read_text()
a=s.index('inductive Tree');b=s.index("'''",a);s=s[:a]+f'def witness := {family}.independentWitness\n'+s[b:]
s=replace(s,common+[("'algebra-observation'",repr(label)),("'mathematics-algebra-observer-v1'",repr(observer)),("'complete-alg-'",repr('complete-'+short+'-')),("'ALG'",repr(short.upper())),("'complete finite operation enumeration'",repr(m)),("'complete_algebra_witness'",repr(key))])
execution=write('execution',s)
lineage=write('lineage',replace((d/'algebra_lineage.py').read_text(),[
 ('Algebra',family),('272:288',f'{start-1487}:{start+count-1487}'),('1759',str(start)),('1758',str(start-1)),('1774\n',f'{start+count-1}\n'),('algebra-order',short+'-order')]))
record=write('record',replace((d/'record_algebra.py').read_text(),common+[
 (f'{start},1775',f'{start},{start+count}'),('1758',str(start-1)),('alg-001-016',base.replace('_','-'))]))
data=spec.read_text().replace('for i,(n,(cid,title,rel,statement))', 'for i,(n,(cid,title,rel))')
stmt=next(n.value for n in make.body if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='statement')
assert isinstance(stmt,ast.JoinedStr) and ast.unparse(stmt.values[0].value)=='title'
data=data.replace(' pos=', ' statement=title+'+repr(stmt.values[1].value)+'\n pos=')
spec.write_text(data)
for p in [spec,execution,lineage]:subprocess.run([sys.executable,str(p)],check=True)
