from pathlib import Path as P
import ast,json,re
d=P('milestone2781');o=P('SFT/MathematicsTranslation');pin=P('milestone1500/pinned')
def read(p):return json.loads(p.read_bytes())
def save(p,s):
 if p.exists():assert p.read_text()==s,p
 else:p.write_text(s)
def astfile(p):return ast.parse((pin/p).read_text())
def vals(t):return {n.targets[0].id:n.value for n in t.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
src=read(d/'review/2501-source.json');base=src['base']
law=astfile('sft/quantum_computation/'+base+'_laws_v1.py')
v=vals(law);func={n.name:n for n in law.body if isinstance(n,ast.FunctionDef)}
q=lambda x:json.dumps(x,ensure_ascii=False)
axes=[(r.args[0].value,r.args[1].value,r.args[2]) for r in func['dimensions'].body[0].value.elts]
common='import SFT.MathematicsTranslation.ReversibleKernel\nimport SFT.MathematicsTranslation.ReversibleObservations\nnamespace SFT.MathematicsTranslation.ReversibleQuantumForms\ndef dimensions (relation : String) : List Dimension := [\n'
def dimension(k,r,a):
 choice=q(a.value) if isinstance(a,ast.Constant) else 'relation'
 reason=(q(a.value+' retains the required exact '+k+' structure.') if isinstance(a,ast.Constant) else '(relation ++ '+q(' retains the required exact '+k+' structure.')+')')
 return '  binaryDimension '+' '.join([q(k),q(f'Which {k} coordinate preserves the quantum obligation?'),q(r),q(r+f' removes the required exact {k} structure.'),choice,reason])
common+=',\n'.join(dimension(*row) for row in axes)+']\n'
common+=(o/'FormalComputationCommon.lean').read_text().split('def empiricalRegistration')[1]
common=common.replace('\n (s : LawSpec)','\ndef empiricalRegistration (s : LawSpec)').replace('FormalKernel','ReversibleKernel').replace('end SFT.MathematicsTranslation.FormalComputation','end SFT.MathematicsTranslation.ReversibleQuantumForms')
save(o/'ReversibleQuantumFormsCommon.lean',common)
defs=ast.literal_eval(v['DEFINITIONS'])
def literal(t):
 if isinstance(t,ast.Name):return env[t.id]
 if isinstance(t,ast.Constant):return t.value
 if isinstance(t,ast.JoinedStr):return ''.join(literal(x) for x in t.values)
 if isinstance(t,ast.FormattedValue):return literal(t.value)
 if isinstance(t,ast.Tuple):return [literal(x) for x in t.elts]
 if ast.unparse(t)=='title.lower()':return title.lower()
 raise ValueError(ast.unparse(t))
fields='claimId title statement dependencies generationRule grammarBoundary dimensions exactResult laws inductionBase inductionStep boundaryExclusions witnesses why derivation check limitations correspondenceTerms'.split()
args=func['make'].body[-1].value.args
assert len(args)==len(fields)+1 and args[1].value=='REVX'
prev=defs['012'][0]
for i,(n,(cid,title,rel,st)) in enumerate(sorted(defs.items())[12:],13):
 pos=2488+i;reg=read(pin/'claims'/cid/'registration.json');deps=['SFT-COMP-HAND-CLASSICAL-QUANTUM-004','SFT-QUANTUM-REVERSIBLE-MODEL-001','SFT-QUANTUM-GATE-001','SFT-QUANTUM-CIRCUIT-001']+([prev] if prev else []);prev=cid
 assert deps==reg['dependencies'] and read(d/'review'/f'{pos}-source.json')['id']==cid
 env=dict(claim_id=cid,title=title,number=n,relation=rel,statement=st,dependencies=deps,observation=v['OBS'].values[i-1].elts[0].value,EXCLUSIONS=ast.literal_eval(v['EXCLUSIONS']))
 lines=[]
 for k,t in zip(fields,args[:1]+args[2:]):
  if k=='dimensions':value='dimensions '+q(rel)
  elif k=='witnesses':value='['+', '.join('⟨'+q(literal(w.args[0]))+','+q(literal(w.args[1]))+','+('observed' if ast.unparse(w.args[2])=='passed' else q(literal(w.args[2])))+'⟩' for w in t.elts)+']'
  else:value=q(literal(t))
  lines.append('  '+k+' := '+value)
 name='ReversibleQuantumForms'+n
 save(o/(name+'.lean'),f'import SFT.MathematicsTranslation.ReversibleTail\nimport SFT.MathematicsTranslation.ReversibleQuantumFormsCommon\nnamespace SFT.MathematicsTranslation.ReversibleQuantumForms.Entry{n}\ndef slug := "REVX"\ndef observed := ReversibleTail.observed {i}\ndef spec : LawSpec where\n'+'\n'.join(lines)+f'\ndef registrationData := empiricalRegistration spec\nend SFT.MathematicsTranslation.ReversibleQuantumForms.Entry{n}\n')
 s=(o/'FormalComputation014Execution.lean').read_text().replace('import SFT.MathematicsTranslation.FiniteProductCensus','import SFT.MathematicsTranslation.ReversibleCensus').replace('FormalComputation014',name).replace('FormalComputationExecution','ReversibleTailExecution').replace('FormalComputation.Entry014','ReversibleQuantumForms.Entry'+n).replace('binding2250','binding'+str(pos)).replace('Binding2250','Binding'+str(pos)).replace('FormalComputationIndependent.witness 14','ReversibleTail.witness '+str(i)).replace('FormalKernel.','ReversibleKernel.').replace('FiniteProductCensus.formal','ReversibleCensus.reversible')
 a=s.index('  let cs : Coordinates');b=s.index('    exact Admitted.empty')
 cs=[(k,a.value if isinstance(a,ast.Constant) else rel) for k,_,a in axes]
 s=s[:a]+'  let cs : Coordinates := ['+', '.join('('+q(k)+','+q(val)+')' for k,val in cs)+']\n  have h : Admitted spec.dimensions cs := by\n    dsimp only [cs, spec, ReversibleQuantumForms.dimensions]\n'+''.join('    refine Admitted.step (c := ⟨'+q(val)+',true,'+q(val+' retains the required exact '+k+' structure.')+'⟩) rfl ?_\n' for k,val in cs)+s[b:]
 if i==15:s=s.replace('reversible spec (by first | decide +kernel | cbv)','reversible spec (by unfold spec; rw [exactObservation]; cbv)')
 save(o/(name+'Execution.lean'),s)
