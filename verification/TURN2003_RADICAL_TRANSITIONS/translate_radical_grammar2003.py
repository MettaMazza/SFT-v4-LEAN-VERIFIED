import ast,pathlib,re,json
w=pathlib.Path('work/turn1064_recovery/SFT/Chemistry')
def dims(path):
 t=ast.parse(path.read_text());n=next(n for n in t.body if isinstance(n,ast.AnnAssign) and getattr(n.target,'id','')=='DIMENSIONS');return [tuple(ast.literal_eval(a) for a in x.args) for x in n.value.elts]
old=dims(pathlib.Path('work/v3-runtime500/sft/chemistry/pericyclic_reaction_law_v1.py'))
new=dims(pathlib.Path('work/pinned_radical2002/radical_reaction_network_law_v1.py'))
s=(w/'PericyclicGrammar.lean').read_text()
# Replace strings atomically, before renaming native identifiers.
mp={a:b for o,n in zip(old,new) for a,b in zip(o,n)}
mp['__'.join(x[3] for x in old)]='__'.join(x[3] for x in new)
t=ast.parse(pathlib.Path('work/pinned_radical2002/radical_reaction_network_batch_v1.py').read_text());spec=next(n.value for n in t.body if isinstance(n,ast.Assign) and any(getattr(x,'id','')=='RADICAL_REACTION_NETWORK_SPEC' for x in n.targets));kw={x.arg:x.value for x in spec.keywords}
for name,key in [('generationRule','generation_rule'),('grammarBoundary','grammar_boundary')]:
 oldstr=re.search(r'def '+name+r' : String := ("[^"\n]*")',s).group(1);mp[json.loads(oldstr)]=ast.literal_eval(kw[key])
s=re.sub(r'"[^"\n]*"',lambda m:json.dumps(mp.get(json.loads(m.group()),json.loads(m.group())),ensure_ascii=False),s)
ids={'PericyclicGrammar':'RadicalNetworkGrammar'}
for o,n in zip(old,new):
 ids[o[0]]=n[0];ids[o[0].capitalize()]=n[0].capitalize()
 for suffix in ['Name','Criterion']:ids[o[0]+suffix]=n[0]+suffix
 ids['h'+o[0]]='h'+n[0]
parts=re.split(r'("[^"\n]*")',s)
s=''.join(part if i%2 else re.sub(r'\b[A-Za-z][A-Za-z0-9]*\b',lambda m:ids.get(m.group(),m.group()),part) for i,part in enumerate(parts))
(w/'RadicalNetworkGrammar.lean').write_text(s)
print('grammar written',len(s))
