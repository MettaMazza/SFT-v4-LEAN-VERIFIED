from pathlib import Path
import sys,json,dataclasses,subprocess
w=Path('work');stage=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((stage/'sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.tesla_resonant_transfer_law_v2 import SPEC as spec
from sft.physics.structural_constants import StructuralPhysicsProgram
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';fixed=['sft/physics/tesla_resonance_family_law_v1.py','sft/physics/tesla_resonant_transfer_law_v2.py','sft/physics/tesla_resonant_transfer_execution_v2.py','sft/physics/structural_constants.py','claims/'+spec.claim_id+'/execution_v3.py']
files=fixed+[f'claims/{d}/{kind}.json'for d in spec.dependencies for kind in ['registration','certificate']]
for f in files:
 p=stage/f;p.parent.mkdir(parents=True,exist_ok=True);raw=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f])
 if p.exists():assert p.read_bytes()==raw,f
 else:p.write_bytes(raw)
manifest=build_source_manifest(stage,[stage/f for f in files]);program=StructuralPhysicsProgram(spec,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
(w/'tesla2091_original_program.json').write_text(json.dumps(expected,indent=2)+'\n');(w/'tesla2091_spec.json').write_text(json.dumps(dataclasses.asdict(spec),indent=2)+'\n');(w/'tesla2091_program_manifest.json').write_text(json.dumps(canonical_value(manifest),indent=2)+'\n');print('PASS original256 programme and15file source manifest')
