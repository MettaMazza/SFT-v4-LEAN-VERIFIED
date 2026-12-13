import ast,json,pathlib,re
w=pathlib.Path('work/turn1064_recovery/SFT/Chemistry');runtime=pathlib.Path('work/v3-runtime500/sft/chemistry')
def getlaw(p):
 t=ast.parse(p.read_text());ds=next(n.value for n in t.body if isinstance(n,ast.AnnAssign) and getattr(n.target,'id','')=='DIMENSIONS');dims=[tuple(ast.literal_eval(a) for a in x.args) for x in ds.elts];deps=next(ast.literal_eval(n.value) for n in t.body if isinstance(n,ast.Assign) and any(getattr(x,'id','')=='DEPENDENCIES' for x in n.targets));f=next(n for n in t.body if isinstance(n,ast.FunctionDef) and n.name=='_witnesses');r=next(n.value for n in f.body if isinstance(n,ast.Return));wit=[tuple(ast.literal_eval(a) for a in x.elts[:2]) for x in r.elts];return dims,deps,wit
def getbatch(p):
 t=ast.parse(p.read_text());n=next(n.value for n in t.body if isinstance(n,ast.Assign) and isinstance(n.value,ast.Call) and getattr(n.value.func,'id','')=='EmpiricalChemistrySpec');out={}
 for a in n.keywords:
  try:out[a.arg]=ast.literal_eval(a.value)
  except (ValueError,TypeError):pass
 return out
old,_,_=getlaw(runtime/'pericyclic_reaction_law_v1.py');new,deps,wit=getlaw(pathlib.Path('work/pinned_radical2002/radical_reaction_network_law_v1.py'))
a=getbatch(runtime/'pericyclic_reaction_batch_v1.py');b=getbatch(pathlib.Path('work/pinned_radical2002/radical_reaction_network_batch_v1.py'))
mp={x:y for o,n in zip(old,new) for x,y in zip(o,n)};mp['__'.join(x[3] for x in old)]='__'.join(x[3] for x in new)
for k in a:
 if isinstance(a[k],str) and k in b:mp[a[k]]=b[k]
for x,y in zip(a['exclusions'],b['exclusions']):mp[x]=y
mp['SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012']='SFT-CHEM-RADICAL-REACTION-NETWORK-013'
s=(w/'PericyclicEvidence.lean').read_text();s=re.sub(r'"[^"\n]*"',lambda m:json.dumps(mp.get(json.loads(m.group()),json.loads(m.group())),ensure_ascii=False),s)
s=s.replace('import SFT.Chemistry.PericyclicWitnesses','import SFT.Chemistry.RadicalNetwork')
ids={'PericyclicEvidence':'RadicalNetworkEvidence','PericyclicGrammar':'RadicalNetworkGrammar'}
for o,n in zip(old,new):
 ids[o[0]]=n[0];ids[o[0]+'Name']=n[0]+'Name'
parts=re.split(r'("[^"\n]*")',s);s=''.join(p if i%2 else re.sub(r'\b[A-Za-z][A-Za-z0-9]*\b',lambda m:ids.get(m.group(),m.group()),p) for i,p in enumerate(parts))
s=re.sub(r'def witnessPassed.*?(?=def claimId)', 'def witnessPassed (n : Nat) : Bool := match RadicalNetwork.operationalWitnesses with\n | .error _ => false\n | .ok rows => ((rows.drop n).head?.map Prod.snd).getD false\ndef witnesses : Value := .array ['+','.join('.array [.text '+json.dumps(k)+',.text '+json.dumps(t)+',.boolean (witnessPassed '+str(i)+')]' for i,(k,t) in enumerate(wit))+']\n',s,flags=re.S)
s=re.sub(r'def dependencies : List String := .*', 'def dependencies : List String := '+json.dumps(deps),s)
(w/'RadicalNetworkEvidence.lean').write_text(s);print(len(s))
