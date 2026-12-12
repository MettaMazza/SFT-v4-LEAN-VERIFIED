from pathlib import Path
import ast,json,re
out=Path('SFT/MathematicsTranslation')
review=Path('milestone2500/review')
pin=Path('milestone1500/pinned')
tree=ast.parse((pin/'sft/computation/semx_001_025_laws_v1.py').read_text())
assign={x.targets[0].id:x.value for x in tree.body if isinstance(x,ast.Assign) and isinstance(x.targets[0],ast.Name)}
fn={x.name:x for x in tree.body if isinstance(x,ast.FunctionDef)}
titles,relations,statements,slugs=[ast.literal_eval(assign[k]) for k in ('TITLES','RELATIONS','STATEMENTS','SLUGS')]
defs={f'{j+1:03}':(f'SFT-COMP-SEMX-{slug}-{j+1:03}',title,rel,st) for j,(title,rel,st,slug) in enumerate(zip(titles,relations,statements,slugs))}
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
for d in fn['dimensions'].body[0].value.elts:
 key=d.args[0].value
 args=[q(key),q(d.args[1].value)]+['relation' if isinstance(a,ast.Name) and a.id in ('rel','relation') else q(ast.literal_eval(a)) for a in d.args[2:]]
 dims.append(args)
common=(out/'ArithmeticCommon.lean').read_text().replace('Arithmetic','FormalComputation')
common=common[:common.index('  binaryDimension')]+',\n'.join('  binaryDimension '+' '.join(a) for a in dims)+']\n\n'+common[common.index('def empiricalRegistration'):]

fields='claimId title statement dependencies generationRule grammarBoundary dimensions exactResult laws inductionBase inductionStep boundaryExclusions witnesses why derivation check limitations correspondenceTerms'.split()
put('ComputationSemanticsCommon',common.replace('FormalComputationOperations','SemanticsObservations').replace('Translation.GeneratedEvidence','Translation.FormalKernel').replace('← registration s hash','← FormalKernel.registration s hash').replace('namespace SFT.MathematicsTranslation.FormalComputation','namespace SFT.MathematicsTranslation.ComputationSemantics').replace('end SFT.MathematicsTranslation.FormalComputation','end SFT.MathematicsTranslation.ComputationSemantics'))
prev=None
for i,(n,(cid,title,rel,statement)) in enumerate(sorted(defs.items())):
 pos=2344+i
 x=json.loads((review/f'{pos}-source.json').read_text())
 assert x['id']==cid
 deps=json.loads((pin/'claims'/cid/'registration.json').read_text())['dependencies']
 if prev:assert prev in deps
 assert deps==json.loads((pin/'claims'/cid/'registration.json').read_text())['dependencies']
 env=dict(n=n,number=n,cid=cid,claim_id=cid,title=title,rel=rel,relation=rel,statement=statement,observation=obs[n],text=obs[n],EX=ast.literal_eval(assign['EXCLUSIONS']),EXCLUSIONS=ast.literal_eval(assign['EXCLUSIONS']),deps=deps,dependencies=deps)
 prev=cid
 lines=[]
 args=fn["make"].body[-1].value.args
 assert ast.unparse(args[1])=="'SEMX'" and ast.unparse(args[2])=="title.lower().replace(' ', '-')"
 assert len(fields)==len(args)-2
 for name,t in zip(fields,args[:1]+args[3:]):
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
 put('ComputationSemantics'+n,f'''import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry{n}
def group := "SEMX"
def slug := {q(title.lower().replace(" ","-"))}
def observed : Bool := SemanticsObservations.observation {i+1}
def spec : LawSpec where
'''+ '\n'.join(lines)+f'''
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry{n}
''')
 template=(out/'FormalComputation014Execution.lean').read_text().replace('014',n).replace('2250',str(pos)).replace('witness 14 =',f'witness {i+1} =').replace('FormalComputationIndependent.witness','SemanticsIndependent.witness').replace('import SFT.MathematicsTranslation.FormalComputationExecution','import SFT.MathematicsTranslation.SemanticsExecution')
 template=template.replace('FormalComputation'+n,'ComputationSemantics'+n).replace('open FormalComputation.Entry','open ComputationSemantics.Entry')
 cs=[(a[0],q(rel) if a[4]=='relation' else a[4],a[5]) for a in dims]
 proof='  let cs : Coordinates := ['+', '.join('('+k+','+v+')' for k,v,_ in cs)+']\n  have h : Admitted spec.dimensions cs := by\n    dsimp only [cs, spec, ComputationSemantics.dimensions]\n'
 for _,v,reason in cs:proof+='    refine Admitted.step (c := ⟨'+v+',true,'+reason+'⟩) rfl ?_\n'
 template=template.replace('match candidateRecords spec','match FormalKernel.candidateRecords spec')
 template=template.split('namespace SFT.MathematicsTranslation.SourceAssembly')[0].rstrip()+'\n'
 put('ComputationSemantics'+n+'Execution',template[:template.index('  let cs : Coordinates')]+proof+template[template.index('    exact Admitted.empty'):])
