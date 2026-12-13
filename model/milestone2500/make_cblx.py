from pathlib import Path as P
import ast,json,re
d=P('milestone2500');o=P('SFT/MathematicsTranslation');pin=P('milestone1500/pinned')
def put(p,s):
 if p.exists():assert p.read_text()==s,p
 else:p.write_text(s)
def read(p):return json.loads(p.read_bytes())
q=json.dumps
x=read(d/'review/2259-source.json');base=x['base'];path='sft/computation/'+base
def parse(p):return ast.parse((pin/p).read_text())
def const(t):return {n.targets[0].id:n.value for n in t.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
vt=parse(x['validator']);v=const(vt);rel=ast.literal_eval(v['RELATIONS'])
axis=next(n for n in vt.body if getattr(n,'name','')=='generated_surface').body[0].value
t=(o/'FormalComputationIndependent.lean').read_text().replace('FormalComputationReconstruction','ComputabilityWitnesses').replace('FormalComputationIndependent','ComputabilityIndependent').replace('formal_computation_witness','computability_witness')
t=t[:t.index('def relations')]+ 'def relations : List String := '+q(rel)+'\ndef axes (relation : String) : List (String × String) := ['+', '.join('('+q(a.value)+','+(q(b.value) if isinstance(b,ast.Constant) else 'relation')+')' for a,b in [x.elts for x in axis.elts])+']\ndef witness (i : Nat) := if i==21 then relations.length==21 && (List.range\' 1 20).all ComputabilityWitnesses.component else ComputabilityWitnesses.component i\n'+t[t.index('def surface'):]
put(o/'ComputabilityIndependent.lean',t)
ext=const(parse(path+'_external_v1.py'))
t=(o/'FormalMachineExternal.lean').read_text().replace('FormalMachineExternal','ComputabilityExternal')
ref=read(d/'review/2251-source.json')
for k,v in ref['constants'].items(): t=t.replace(v,x['constants'][k])
t=re.sub(r'def falsification := .*','def falsification := '+q(ast.literal_eval(ext['FALSIFICATION'])),t)
t=t.replace('FORMX','CBLX').replace('formx-','cblx-').replace('complete formal-computation observation custody','complete family observation custody').replace('complete finite state, transition, grammar, trace, circuit and translation execution supplies the observation; no imported machine axiom, hidden branch or target-selected answer enters','complete generated execution supplies the observation; no imported theorem answer, hidden branch or target-selected survivor enters').replace('CBLX frozen observation files changed','Classical Computation frozen observation files changed').replace('CBLX frozen identities changed','Classical Computation frozen observation identities changed')
put(o/'ComputabilityExternal.lean',t)
t=(o/'FormalMachineBoundExecution.lean').read_text().replace('FormalMachineBoundExecution','ComputabilityExecution').replace('FormalMachineIndependent','ComputabilityIndependent').replace('FormalMachineExternal','ComputabilityExternal').replace('generated_law.py" []','generated_law.py" ["sft/computation/complete_field_observation_v1.py"]')
put(o/'ComputabilityExecution.lean',t)
s=(d/'formx_specs.py').read_text().replace('formx_001_022',base).replace('FORMX','CBLX').replace("prev=defs['014'][0]","prev=None").replace('enumerate(sorted(defs.items())[14:],14)','enumerate(sorted(defs.items()))').replace('2237+i','2259+i').replace("ast.literal_eval(assign['BASE'])[i]","'SFT-COMP-FORMX-COMPLETENESS-022',ast.literal_eval(assign['BASE'])[i]").replace('FormalMachineOperations.observe','ComputabilityOperations.observation').replace('FormalMachineOperations','ComputabilityOperations').replace('FormalMachineWitnesses','ComputabilityIndependent').replace('FormalMachineExecution','ComputabilityExecution')
a=s.index('prev=None');s=s[:a]+"put('ComputabilityFormsCommon',common.replace('FormalComputationOperations','ComputabilityOperations').replace('Translation.GeneratedEvidence','Translation.FormalKernel').replace('← registration s hash','← FormalKernel.registration s hash').replace('namespace SFT.MathematicsTranslation.FormalComputation','namespace SFT.MathematicsTranslation.ComputabilityForms').replace('end SFT.MathematicsTranslation.FormalComputation','end SFT.MathematicsTranslation.ComputabilityForms'))\n"+s[a:]
s=s.replace("put('FormalComputation'+n","put('ComputabilityForms'+n").replace('FormalComputationCommon\n','ComputabilityFormsCommon\n').replace('FormalComputation.Entry','ComputabilityForms.Entry').replace('FormalComputation.dimensions','ComputabilityForms.dimensions')
s=s.replace(" cs=["," template=template.replace('FormalComputation'+n,'ComputabilityForms'+n).replace('open FormalComputation.Entry','open ComputabilityForms.Entry')\n cs=[")
put(d/'cblx_specs.py',s)
exec(compile(s,'cblx_specs.py','exec'),{})
s=(d/'formx_record.py').read_text().replace('formx_001_022',base).replace('range(2251,2259)','range(2259,2280)').replace('i-2236','i-2258').replace("tag=f'FormalComputation","tag=f'ComputabilityForms").replace('FormalMachineExecution.beginExecution','ComputabilityExecution.beginExecution').replace('formx-001-022','cblx-001-021')
a=s.index("*(['FormalConfigIndependent'");b=s.index("f'Binding{i}'",a)
s=s[:a]+"'ComputabilityOperations','ComputabilityWitnesses','ComputabilityFormsCommon','ComputabilityExternal','ComputabilityIndependent','ComputabilityExecution','SourceAssembly','FiniteProductCensus',"+s[b:]
put(d/'cblx_record.py',s)
