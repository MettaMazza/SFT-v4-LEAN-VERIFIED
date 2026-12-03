from pathlib import Path
import sys,json,dataclasses
w=Path('work');stage=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((stage/'sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_empirical_v1 import SPEC,ObservationalEmpiricalPhysicsProgram
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
pin=json.load(open(w/'vacuum2100_source_pin.json'));assert pin['status']=='PASS';manifest=build_source_manifest(stage,[stage/x['path']for x in pin['files']]);program=ObservationalEmpiricalPhysicsProgram(SPEC,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
(w/'vacuum2100_original_program.json').write_text(json.dumps(expected,indent=2)+'\n');(w/'vacuum2100_spec.json').write_text(json.dumps(dataclasses.asdict(SPEC),indent=2)+'\n');(w/'vacuum2100_program_manifest.json').write_text(json.dumps(canonical_value(manifest),indent=2)+'\n');print('PASS original256 observational programme and32source-artifact manifest')
