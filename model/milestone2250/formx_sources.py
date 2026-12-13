from pathlib import Path
import json,ast,subprocess,sys
d=Path('milestone2250');o=Path('SFT/MathematicsTranslation');pin=Path('milestone1500/pinned')
s=(d/'sem_specs.py').read_text().replace('SemanticRecords','FormalComputation').replace('sft/information_science/sem_001_012','sft/computation/formx_001_022').replace('InformationKernel','FormalKernel').replace("assign['DEF']","assign['DEFINITIONS']").replace('2207+i','2237+i').replace('sorted(defs.items())','sorted(defs.items())[:14]').replace("q(key+'?')","q(d.args[1].value)").replace('for a in d.args[1:]','for a in d.args[2:]')
s=s.replace("['SFT-INFO-CORR-COMPLETENESS-016']","['SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006','SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006',ast.literal_eval(assign['BASE'])[i]]")
s=s.replace('assert len(fields)==len(fn["make"].body[-1].value.args)','args=fn["make"].body[-1].value.args\n assert ast.unparse(args[1])=="\'FORMX\'" and ast.unparse(args[2])=="title.lower().replace(\' \', \'-\')"\n assert len(fields)==len(args)-2').replace('zip(fields,fn["make"].body[-1].value.args)','zip(fields,args[:1]+args[3:])')
s=s.replace('def observed : Bool', 'def group := "FORMX"\ndef slug := {q(title.lower().replace(" ","-"))}\ndef observed : Bool')
p=d/'formx_specs.py';p.write_text(s);subprocess.run([sys.executable,str(p)],check=True)
src=json.loads((d/'review/2237-source.json').read_bytes());base=src['base']
def ext(short,b):
 branch='computation' if short=='formx' else 'information_science'
 t=ast.parse((pin/f'sft/{branch}/{b}_external_v1.py').read_text())
 return [next(n.value for n in ast.walk(t) if isinstance(n,ast.Constant) and isinstance(n.value,str) and n.value.startswith('Reject if')),next(n.value.elts[-1].value for n in ast.walk(t) if isinstance(n,ast.Assign) and getattr(n.targets[0],'id',None)=='measurements')]
ref=json.loads((d/'review/2207-source.json').read_bytes())
s=(o/'SemanticRecordsExternal.lean').read_text()
for k,v in ref['constants'].items():s=s.replace(v,src['constants'][k])
for a,b in zip(ext('sem',ref['base']),ext('formx',base)):s=s.replace(a,b)
s=s.replace('InformationKernel.validate','FormalKernel.validate').replace('SemanticRecords','FormalComputation').replace('INFO-SEM','COMP-FORMX').replace('SEM','FORMX').replace('complete-sem-','complete-formx-').replace('-observation-retained','-execution-retained').replace('-EXACT-OBSERVATION','-EXACT-EXECUTION').replace('"sem-observation"','"formx-execution"').replace('"exact observation:','"exact execution:').replace('complete family observation custody','complete formal-computation observation custody')
(o/'FormalComputationExternal.lean').write_text(s)
t=ast.parse((pin/src['validator']).read_text());rel=ast.literal_eval(next(n.value for n in t.body if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='RELATIONS'));axes=next(n for n in t.body if getattr(n,'name',None)=='generated_surface').body[0].value
s=(o/'SemanticRecordsIndependent.lean').read_text().replace('SemanticRecords','FormalComputation')
a=s.index('def relations');b=s.index('def surface')
s=s[:a]+'def relations : List String := '+json.dumps(rel)+'\ndef axes (relation : String) : List (String × String) := ['+', '.join('('+json.dumps(row.elts[0].value)+','+(json.dumps(row.elts[1].value) if isinstance(row.elts[1],ast.Constant) else 'relation')+')' for row in axes.elts)+']\ndef witness := FormalComputationReconstruction.component\n'+s[b:]
s=s.replace('complete_semantic_witness','formal_computation_witness')
import re
s=re.sub(r'"complete_[a-z_]+_witness"','"formal_computation_witness"',s)
(o/'FormalComputationIndependent.lean').write_text(s)
(o/'FormalComputationExecution.lean').write_text((o/'SemanticRecordsExecution.lean').read_text().replace('SemanticRecords','FormalComputation').replace('InformationKernel','FormalKernel').replace('sft/information_science/','sft/computation/'))
identity=json.loads((d/'review/validator-identities.json').read_bytes())[src['id']]['validator_id']
s=(d/'sem_record.py').read_text().replace('SemanticRecords','FormalComputation').replace('sft/information_science/sem_001_012','sft/computation/formx_001_022').replace('range(2207,2219)','range(2237,2251)').replace('i-2206','i-2236').replace('sft-information-science-sem-001-012-independent-python/1',identity).replace("'InformationKernel'","'FormalKernel'")
(d/'formx_record.py').write_text(s)
