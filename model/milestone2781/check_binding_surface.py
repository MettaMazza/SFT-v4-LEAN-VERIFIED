"""Check the published and historical identities, including the V3 code that consumes them."""
import ast,hashlib,json
from pathlib import Path
d=Path('milestone2781/review');src=Path('milestone1500/pinned')
p=src/'sft/openai_2026/execution_v1.py'
factory=next(f for f in ast.parse(p.read_bytes()).body if getattr(f,'name','')=='build_execution')
digest=next(a.value for a in factory.body if isinstance(a,ast.Assign) and a.targets[0].id=='source_hash')
assert ast.unparse(digest)=='build_source_manifest(root, source_files).manifest_hash'
ret=next(f.value for f in factory.body if isinstance(f,ast.Return))
assert ast.unparse(ret.args[0])=='OpenAI2026Program(spec, source_hash)'
spec=src/'sft/openai_2026/derivation_v1.py'
c=next(x for x in ast.parse(spec.read_bytes()).body if getattr(x,'name','')=='OpenAI2026Program')
reg=next(m for m in c.body if getattr(m,'name','')=='registration')
print(ast.unparse(reg)[-600:])
src_hash=next(kw for node in ast.walk(reg) if isinstance(node,ast.Call) for kw in node.keywords if kw.arg=='source_hash')
record={'execution_factory':str(p),'source_bytes_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'factory_source_expression':ast.unparse(digest),'program_constructor':ast.unparse(ret.args[0]),'registration_source_expression':ast.unparse(src_hash.value),'published_binding_receipt':'milestone1500/checks/PublishedReconstruction.json','historical_comparison':'milestone2781/review/historical-binding-snapshot.json'}
(d/'execution-source-selection.json').write_text(json.dumps(record,indent=2)+'\n')
