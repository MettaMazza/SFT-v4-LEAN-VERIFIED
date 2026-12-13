from pathlib import Path
import subprocess,hashlib,json
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';root=Path('work/pinned1312');cid='SFT-COMP-CPLX-CONVENTIONAL-TRANSLATION-003';paths=['sft/computation/generated_law.py','sft/computation/lineage_laws.py','sft/computation/correspondence_return_laws.py','sft/computation/complexity/conventional_translation/law.py',f'claims/{cid}/execution.py',f'claims/{cid}/independent_validator.py',f'claims/{cid}/certificate.json'];rows=[]
for rel in paths:
 b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+rel]);p=root/rel;p.parent.mkdir(parents=True,exist_ok=True)
 if p.exists(): assert p.read_bytes()==b,rel
 else:p.write_bytes(b)
 rows.append(dict(path=rel,sha256=hashlib.sha256(b).hexdigest(),bytes=len(b)))
Path('work/translation2111_source_pin.json').write_text(json.dumps(dict(status='PASS',commit=pin,files=rows),indent=2)+'\n')
s=Path('work/pnp_spec865.py').read_text();a=s.index("spec=ns['P_NP']");s=s[:a]+'''tree=ast.parse(source('sft/computation/correspondence_return_laws.py'))
selected=[n for n in tree.body if isinstance(n,(ast.FunctionDef,ast.Assign))]
exec(compile(ast.Module(body=selected,type_ignores=[]),'pinned-correspondence_return_laws.py','exec',flags=__import__('__future__').annotations.compiler_flag),ns)
spec=ns['CONDITIONAL_TRANSLATION'];spec.validate();values=dataclasses.asdict(spec);closure=ns['closure_record'](spec);completeness=ns['completeness_record'](spec);q=lambda x:json.dumps(x,ensure_ascii=False)
if __name__=='__main__':Path('work/translation2111_spec.json').write_text(json.dumps(values,indent=2));print(spec.claim_id,len(ns['candidate_records'](spec)))
''';Path('work/translation2111_spec.py').write_text(s)
