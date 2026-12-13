from pathlib import Path
import sys,json,dataclasses,ast
runtime=Path('work/v3-runtime500');sys.path.insert(0,str(runtime.resolve()))
from sft.chemistry.pericyclic_reaction_batch_v1 import PERICYCLIC_REACTION_SPEC as STATE_SYMMETRY_SPEC
spec=STATE_SYMMETRY_SPEC;spec.validate();values=dataclasses.asdict(spec);q=lambda x:json.dumps(x,ensure_ascii=False)
dims=[[d.key,'',d.choices[0].name,d.choices[0].reason,d.choices[1].name,d.choices[1].reason] for d in spec.dimensions]
kw={k:ast.parse(repr(v),mode='eval').body for k,v in values.items()}
Path('work/pericyclic1941_spec.json').write_text(json.dumps(values,indent=2))
cid=spec.claim_id
