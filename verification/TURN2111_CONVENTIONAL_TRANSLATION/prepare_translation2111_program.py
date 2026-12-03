from pathlib import Path
import sys,json,dataclasses
w=Path('work');stage=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.computation;sft.computation.__path__=[str((stage/'sft/computation').resolve())]+list(sft.computation.__path__)
from sft.computation.correspondence_return_laws import CONDITIONAL_TRANSLATION as SPEC
from sft.computation.generated_law import GeneratedComputationProgram
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
pin=json.load(open(w/'translation2111_source_pin.json'));manifest=build_source_manifest(stage,[stage/x['path']for x in pin['files'][:5]]);cert=json.load(open(stage/'claims'/SPEC.claim_id/'certificate.json'));assert manifest.manifest_hash==cert['source_manifest_hash'];program=GeneratedComputationProgram(SPEC,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
(w/'translation2111_original_program.json').write_text(json.dumps(expected,indent=2)+'\n');(w/'translation2111_program_manifest.json').write_text(json.dumps(canonical_value(manifest),indent=2)+'\n');print('PASS exact5source-filemanifest and original256programme',manifest.manifest_hash)
