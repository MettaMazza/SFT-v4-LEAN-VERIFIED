from pin import *
import ast
for row in read('historical-fidelity/assembly/dependency-order.json')['plan'][500:514]:
 if (root/'milestone2000/review'/f"{row['position']}-source.json").exists():continue
 k=row['id'];cp=current(k);c=get(cp);folder='claims/'+k+'/';w=folder+c.get('execution_file','execution.py')
 mod=next(x.module for x in ast.parse(raw(w)).body if isinstance(x,ast.ImportFrom) and x.module.startswith('sft.information_science.'))
 base=mod.split('.')[-1].split('_execution')[0]
 ext='sft/information_science/'+base+'_external_v1.py'
 constants={x.targets[0].id:ast.literal_eval(x.value) for x in ast.parse(raw(ext)).body if isinstance(x,ast.Assign) and getattr(x.targets[0],'id','') in ('REGISTRY','VECTOR','REGISTRY_HASH','VECTOR_HASH','RECONCILIATION')}
 files=['sft/information_science/generated_law.py','sft/information_science/'+base+'_laws_v1.py',ext,mod.replace('.','/')+'.py',constants['REGISTRY'],constants['VECTOR'],w]
 if 'RECONCILIATION' in constants:files.append(constants['RECONCILIATION'])
 for dep in get(folder+'registration.json')['dependencies']:files.extend(['claims/'+dep+'/registration.json',current(dep)])
 manifest=[dict(path=p,content_hash=sha(raw(p))) for p in sorted(set(files))]
 assert identity(manifest)==c['source_manifest_hash'],k
 for name in ['candidate_census','elimination_receipt','controls','empirical_validation']:get(folder+name+'.json')
 validator='generated/information_science/'+base+'_validator_v1.py';raw(validator)
 (root/'milestone2000/review'/f"{row['position']}-source.json").write_text(dump(dict(pin=pin,id=k,certificate=cp,execution=w,validator=validator,manifest=manifest,base=base,constants=constants)))
 print(row['position'],k,flush=True)
