from pathlib import Path
import sys,json,dataclasses,subprocess
w=Path('work');stage=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((stage/'sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_law_v1 import COMPLETE_LEDGER_SPEC as spec
from sft.physics.structural_constants import StructuralPhysicsProgram
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';fixed=['sft/physics/vacuum_inertia_drive_family_law_v1.py','sft/physics/vacuum_inertia_drive_family_execution_v1.py','sft/physics/structural_constants.py','claims/'+spec.claim_id+'/execution.py']
files=fixed+[f'claims/{d}/{kind}.json'for d in spec.dependencies for kind in ['registration','certificate']]
for f in files:
 p=stage/f;p.parent.mkdir(parents=True,exist_ok=True);raw=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f])
 if p.exists():assert p.read_bytes()==raw,f
 else:p.write_bytes(raw)
manifest=build_source_manifest(stage,[stage/f for f in files]);program=StructuralPhysicsProgram(spec,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
(w/'vacuum2098_original_program.json').write_text(json.dumps(expected,indent=2)+'\n');(w/'vacuum2098_spec.json').write_text(json.dumps(dataclasses.asdict(spec),indent=2)+'\n');(w/'vacuum2098_program_manifest.json').write_text(json.dumps(canonical_value(manifest),indent=2)+'\n');print('PASS original programme',len(census.candidates),'candidates;',len(files),'manifest files')
