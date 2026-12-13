from pathlib import Path
import ast,sys
from literal_predicates import boolean,Unsupported
root=Path('milestone1500/pinned')
name=sys.argv[1];role=sys.argv[2];family=sys.argv[3];law=role=='Operations'
p=next((root/('sft/quantum_computation' if law else 'generated/quantum_computation')).glob(family+'*'+('laws' if law else 'validator')+'_v1.py'))
t=ast.parse(p.read_text())
if law:
 v=next(x.value for x in t.body if isinstance(x,ast.Assign) and getattr(x.targets[0],'id','')=='OBS')
 exprs=[x.elts[1] for x in v.values]
else:
 f=next(x for x in t.body if getattr(x,'name','')=='independent_witness')
 exprs=next(s.value.elts for s in f.body if isinstance(s,ast.Assign) and getattr(s.targets[0],'id','')=='checks')
d=Path('milestone2781');prefix=d/(name+role+'.prefix');overrides=d/(name+role+'.cases')
custom={int(l.split(' => ',1)[0]):l.split(' => ',1)[1] for l in overrides.read_text().splitlines()} if overrides.exists() else {}
lines=[];missing=[]
for i,x in enumerate(exprs,1):
 try:s=custom[i] if i in custom else boolean(x)
 except Unsupported:missing.append((i,ast.unparse(x)));continue
 lines.append(' | '+str(i)+' => '+s)
if missing:
 for i,s in missing:print(i,s)
 sys.exit(1)
p=Path('SFT/MathematicsTranslation')/(name+role+'.lean')
assert not Path('milestone1500/checks',p.stem+'.json').exists()
p.write_text(prefix.read_text()+'\n'+'\n'.join(lines)+'\n | _ => false\nend SFT.MathematicsTranslation.'+p.stem+'\n')
