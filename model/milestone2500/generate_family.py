"""Generate source-bound entry specifications for the computation families sharing the archived interface."""
from pathlib import Path as P
import ast,json,sys,re
d=P('milestone2500');out=P('SFT/MathematicsTranslation');pin=P('milestone1500/pinned')
pos,end=map(int,sys.argv[1:3]);family,tag,ops=sys.argv[3:6]
key=family.lower()
def read(p):return json.loads(p.read_bytes())
def save(p,s):
 if p.exists():assert p.read_text()==s,p
 else:p.write_text(s)
cfg=read(d/'review'/f'{pos}-source.json');ref=read(d/'review/2259-source.json')
vt=ast.parse((pin/cfg['validator']).read_text())
def vals(t):return {n.targets[0].id:n.value for n in t.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
v=vals(vt);rels=ast.literal_eval(v['RELATIONS'])
surface=next(n for n in vt.body if getattr(n,'name','') in ['surface','generated_surface'])
axes=next(n.value for n in surface.body if isinstance(n,ast.Assign) and isinstance(n.value,ast.Tuple))
last=len(rels); assert last==end-pos+1
identity=next(n.value for n in ast.walk(ast.parse((pin/next(x['path'] for x in cfg['manifest'] if cfg['base']+'_execution' in x['path'])).read_text())) if isinstance(n,ast.Constant) and isinstance(n.value,str) and 'independent-python/' in n.value)
certkey=next(k.value for n in ast.walk(vt) if isinstance(n,ast.Dict) for k in n.keys if isinstance(k,ast.Constant) and str(k.value).endswith('_witness'))
t=(out/'ComputabilityIndependent.lean').read_text()
q=json.dumps
a=t.index('def relations');b=t.index('def surface')
t=t[:a]+'def relations : List String := '+q(rels)+'\ndef axes (relation : String) : List (String × String) := ['+', '.join('('+q(x.value)+','+(q(y.value) if isinstance(y,ast.Constant) else 'relation')+')' for x,y in [a.elts for a in axes.elts])+f"]\ndef witness (i : Nat) := if i=={last} then relations.length=={last} && (List.range' 1 {last-1}).all {ops}Witnesses.component else {ops}Witnesses.component i\n"+t[b:]
if key in ('valid','hand'):
 t=t.replace('HandoffSource FormalComputation','HandoffSource')
 t=re.sub(r'^def witness .*$',f'def witness := {ops}Witnesses.component',t,flags=re.M)
save(out/(ops+'Independent.lean'),t.replace('ComputabilityIndependent',ops+'Independent').replace('ComputabilityWitnesses',ops+'Witnesses').replace('computability_witness',certkey))
ext=next(x['path'] for x in cfg['manifest'] if cfg['base']+'_external_' in x['path'])
extast=ast.parse((pin/ext).read_text());decl=vals(extast)
observer=next(n.value for n in ast.walk(extast) if isinstance(n,ast.Constant) and isinstance(n.value,str) and n.value.endswith('observer-v1'))
t=(out/'ComputabilityExternal.lean').read_text()
for k,value in ref['constants'].items():t=t.replace(value,cfg['constants'][k])
t=re.sub(r'def falsification := .*','def falsification := '+q(ast.literal_eval(decl['FALSIFICATION'])),t)
save(out/(ops+'External.lean'),t.replace('classical-computation-cblx-observer-v1',observer).replace('ComputabilityExternal',ops+'External').replace('CBLX',family).replace('cblx-',key+'-'))
t=(out/'ComputabilityExecution.lean').read_text().replace('Computability',ops)
save(out/(ops+'Execution.lean'),t)
spec=(d/'cblx_specs.py').read_text().replace(ref['base'],cfg['base']).replace('ComputabilityForms',tag).replace('ComputabilityOperations',ops+'Observations').replace('ComputabilityIndependent',ops+'Independent').replace('ComputabilityExecution',ops+'Execution').replace('CBLX',family).replace('2259+i',str(pos)+'+i')
spec=spec.replace("defs=ast.literal_eval(assign['DEFINITIONS'])","""titles,relations,statements,slugs=[ast.literal_eval(assign[k]) for k in ('TITLES','RELATIONS','STATEMENTS','SLUGS')]
defs={f'{j+1:03}':(f'SFT-COMP-"""+family+"""-{slug}-{j+1:03}',title,rel,st) for j,(title,rel,st,slug) in enumerate(zip(titles,relations,statements,slugs))}""")
spec=spec.replace("deps=['SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006','SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006','SFT-COMP-FORMX-COMPLETENESS-022',ast.literal_eval(assign['BASE'])[i]]+([prev] if prev else [])","deps=json.loads((pin/'claims'/cid/'registration.json').read_text())['dependencies']\n if prev:assert prev in deps")
if key=='valid':
 spec=spec.replace("titles,relations,statements,slugs=[ast.literal_eval(assign[k]) for k in ('TITLES','RELATIONS','STATEMENTS','SLUGS')]",'''titles,relations,slugs=[ast.literal_eval(assign[k]) for k in ('TITLES','RELATIONS','SLUGS')]
cat=assign['STATEMENTS']; comp=cat.left.args[0]
assert ast.unparse(comp.generators[0].iter) == 'TITLES[:-3]' and ast.unparse(comp.elt.values[0].value)=='title'
statements=[title+comp.elt.values[1].value for title in titles[:-3]]+list(ast.literal_eval(cat.right))''')
save(d/(key+'_specs.py'),spec);exec(compile(spec,key+'_specs.py','exec'),{})
rec=(d/'cblx_record.py').read_text().replace(ref['base'],cfg['base']).replace('range(2259,2280)',f'range({pos},{end+1})').replace('i-2258',f'i-{pos-1}').replace('ComputabilityForms',tag).replace('Computability',ops).replace('sft-classical-computation-cblx-001-021-independent-python/1',identity).replace("'"+ops+"Operations',","'"+ops+"Operations','"+ops+"Observations',")
save(d/(key+'_record.py'),rec)
