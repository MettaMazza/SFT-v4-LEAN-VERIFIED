from pathlib import Path
import ast,json,re
out=Path('SFT/MathematicsTranslation')
review=Path('milestone2000/review')
pin=Path('milestone1500/pinned')
tree=ast.parse((pin/'sft/mathematics/valid_001_012_laws_v1.py').read_text())
assign={x.targets[0].id:x.value for x in tree.body if isinstance(x,ast.Assign) and isinstance(x.targets[0],ast.Name)}
fn={x.name:x for x in tree.body if isinstance(x,ast.FunctionDef)}
defs=ast.literal_eval(assign['DEF'])
obs={k.value:v.elts[0].value for k,v in zip(assign['OBS'].keys,assign['OBS'].values)}
q=lambda x:json.dumps(x,ensure_ascii=False)
def put(name,s):
 p=out/(name+'.lean')
 if p.exists():assert p.read_text()==s,name
 else:p.write_text(s)
def literal(t):
 if isinstance(t,ast.Constant):return t.value
 if isinstance(t,ast.Name):return env[t.id]
 if isinstance(t,ast.JoinedStr):return ''.join(literal(v) for v in t.values)
 if isinstance(t,ast.FormattedValue):return literal(t.value)
 if isinstance(t,ast.Call) and ast.unparse(t)=='title.lower()':return title.lower()
 if isinstance(t,ast.Tuple):return [literal(v) for v in t.elts]
 raise ValueError(ast.dump(t))
dims=[]
for d in fn['dims'].body[0].value.elts:
 key=d.args[0].value
 args=[q(key),q(key+'?')]+['relation' if isinstance(a,ast.Name) and a.id=='rel' else q(ast.literal_eval(a)) for a in d.args[1:]]
 dims.append(args)
common=(out/'ArithmeticCommon.lean').read_text().replace('Arithmetic','Validation')
common=common[:common.index('  binaryDimension')]+',\n'.join('  binaryDimension '+' '.join(a) for a in dims)+']\n\n'+common[common.index('def empiricalRegistration'):]

fields='claimId title statement dependencies generationRule grammarBoundary dimensions exactResult laws inductionBase inductionStep boundaryExclusions witnesses why derivation check limitations correspondenceTerms'.split()
put('ValidationCommon',common.replace('ValidationOperations','ValidationObservations'))
prev=None
for i,(n,(cid,title,rel)) in enumerate(sorted(defs.items())):
 statement=title+' is the complete exact, disjoint, all-outcomes-preserved receipt reconstruction required by the frozen Mathematics census.'
 pos=1969+i
 x=json.loads((review/f'{pos}-source.json').read_text())
 assert x['id']==cid
 deps=['SFT-MATH-XINT-ONE-OWNER-IDENTITY-008']+([prev] if prev else [])
 assert deps==json.loads((pin/'claims'/cid/'registration.json').read_text())['dependencies']
 env=dict(n=n,cid=cid,title=title,rel=rel,statement=statement,text=obs[n],EX=ast.literal_eval(assign['EX']),deps=deps)
 prev=cid
 lines=[]
 assert len(fields)==len(fn["make"].body[-1].value.args)
 for name,t in zip(fields,fn["make"].body[-1].value.args):
  if name=='dimensions':value='dimensions '+q(rel)
  elif name=='witnesses':
   ws=[]
   for w in t.elts:
    a,b,c=w.args
    passed='observed' if ast.unparse(c)=='passed' else q(literal(c))
    ws.append('⟨'+q(literal(a))+','+q(literal(b))+','+passed+'⟩')
   value='['+', '.join(ws)+']'
  else:value=q(literal(t))
  lines.append('  '+name+' := '+value)
 put('Validation'+n,f'''import SFT.MathematicsTranslation.ValidationCommon
namespace SFT.MathematicsTranslation.Validation.Entry{n}
def observed : Bool := observation {i+1}
def spec : LawSpec where
'''+ '\n'.join(lines)+f'''
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Validation.Entry{n}
''')
 template=(out/'Arithmetic001Execution.lean').read_text().replace('Arithmetic','Validation').replace('001',n).replace('1691',str(pos)).replace('witness 1 =',f'witness {i+1} =')
 cs=[(a[0],q(rel) if a[4]=='relation' else a[4],a[5]) for a in dims]
 proof='  let cs : Coordinates := ['+', '.join('('+k+','+v+')' for k,v,_ in cs)+']\n  have h : Admitted spec.dimensions cs := by\n    dsimp only [cs, spec, Validation.dimensions]\n'
 for _,v,reason in cs:proof+='    refine Admitted.step (c := ⟨'+v+',true,'+reason+'⟩) rfl ?_\n'
 template=template.split('namespace SFT.MathematicsTranslation.SourceAssembly')[0].rstrip()+'\n'
 put('Validation'+n+'Execution',template[:template.index('  let cs : Coordinates')]+proof+template[template.index('    exact Admitted.empty'):])
