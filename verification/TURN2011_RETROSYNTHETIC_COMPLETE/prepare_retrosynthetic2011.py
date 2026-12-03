import ast,json,pathlib,re
w=pathlib.Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
def law(p):
 t=ast.parse(p.read_text());data={}
 for n in t.body:
  key=getattr(n.target,'id','') if isinstance(n,ast.AnnAssign) else getattr(n.targets[0],'id','') if isinstance(n,ast.Assign) else ''
  if key=='DIMENSIONS':data[key]=[tuple(ast.literal_eval(a) for a in x.args) for x in n.value.elts]
  elif key in ['DEPENDENCIES','EXACT_RESULT']:data[key]=ast.literal_eval(n.value)
 f=next(x for x in t.body if isinstance(x,ast.FunctionDef) and x.name=='_witnesses');ret=next(x.value for x in f.body if isinstance(x,ast.Return));data['witnesses']=[tuple(ast.literal_eval(a) for a in x.elts[:2]) for x in ret.elts];return data
def batch(p):
 t=ast.parse(p.read_text());call=next(n.value for n in t.body if isinstance(n,ast.Assign) and isinstance(n.value,ast.Call) and getattr(n.value.func,'id','')=='EmpiricalChemistrySpec');out={}
 for k in call.keywords:
  try:out[k.arg]=ast.literal_eval(k.value)
  except (ValueError,TypeError):pass
 return out
old=law(w/'pinned_radical2002/radical_reaction_network_law_v1.py');new=law(w/'pinned_retrosynthetic2011/retrosynthetic_reconstruction_law_v1.py');values=batch(w/'pinned_retrosynthetic2011/retrosynthetic_reconstruction_batch_v1.py');ob=batch(w/'pinned_radical2002/radical_reaction_network_batch_v1.py');mp={a:b for o,n in zip(old['DIMENSIONS'],new['DIMENSIONS']) for a,b in zip(o,n)};mp[old['EXACT_RESULT']]=new['EXACT_RESULT'];mp.update({o[0]+'=':n[0]+'=' for o,n in zip(old['DIMENSIONS'],new['DIMENSIONS'])})
for key in ['generation_rule','grammar_boundary']:mp[ob[key]]=values[key]
s=(r/'RadicalNetworkGrammar.lean').read_text();s=re.sub(r'"[^"\n]*"',lambda m:json.dumps(mp.get(json.loads(m.group()),json.loads(m.group())),ensure_ascii=False),s);ids={'RadicalNetworkGrammar':'RetrosynthesisGrammar'}
for o,n in zip(old['DIMENSIONS'],new['DIMENSIONS']):
 for a,b in [(o[0],n[0]),(o[0].capitalize(),n[0].capitalize()),('h'+o[0],'h'+n[0]),(o[0]+'Name',n[0]+'Name'),(o[0]+'Criterion',n[0]+'Criterion')]:ids[a]=b
parts=re.split(r'("[^"\n]*")',s);s=''.join(x if i%2 else re.sub(r'\b[A-Za-z][A-Za-z0-9]*\b',lambda m:ids.get(m.group(),m.group()),x) for i,x in enumerate(parts));(r/'RetrosynthesisGrammar.lean').write_text(s)
q=lambda x:json.dumps(x,ensure_ascii=False);cid='SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016';values['dependencies']=new['DEPENDENCIES'];values['exact_result']=new['EXACT_RESULT'];dims=[[k,'',bad,br,good,gr] for k,bad,br,good,gr in new['DIMENSIONS']]
g=(w/'pericyclic_evidence1941.py').read_text().split('\n',1)[1];g=g[:g.index("# The exclusion support")];scope=dict(Path=pathlib.Path,q=q,cid=cid,values=values,dims=dims);exec(g,scope);s=scope['s'].replace('import «work».PericyclicGrammar1941','import SFT.Chemistry.RetrosynthesisGrammar\nimport SFT.Chemistry.Retrosynthesis').replace('SFT.Physics.PericyclicEvidence','SFT.Chemistry.RetrosynthesisEvidence').replace('PericyclicGrammar','RetrosynthesisGrammar').replace('branch := "physics"','branch := "chemistry"')
a=s.index('def onePairWitness');b=s.index('def claimId',a);s=s[:a]+'''def witnessPassed (n : Nat) : Bool := match Retrosynthesis.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
'''+ 'def witnesses : Value := .array ['+','.join('.array [.text '+q(k)+',.text '+q(t)+',.boolean (witnessPassed '+str(i)+')]' for i,(k,t) in enumerate(new['witnesses']))+']\n'+s[b:];s=s.replace('with carrier :=','with target :=');(r/'RetrosynthesisEvidence.lean').write_text(s)
(w/'retrosynthetic2011_spec.json').write_text(json.dumps(dict(values=values,dimensions=new['DIMENSIONS'],witnesses=new['witnesses']),indent=2)+'\n')
print('Generated exact eight-axis grammar and evidence from source AST;3original exclusions;10native witness bindings')
