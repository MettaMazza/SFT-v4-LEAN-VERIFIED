from pathlib import Path
import sys,json,dataclasses,subprocess,hashlib
w=Path('work');stage=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.engineering;sft.engineering.__path__=[str((stage/'sft/engineering').resolve())]+list(sft.engineering.__path__)
from sft.engineering.novel_translation_addendum_laws_v1 import PROTOCOL as spec,EngineeringProtocolProgram as Program,consciousness_placebo_protocol
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';fixed=['sft/engineering/novel_translation_addendum_laws_v1.py','sft/engineering/novel_translation_addendum_execution_v1.py','sft/engineering/novel_translation_laws_v1.py','sft/physics/structural_constants.py','claims/'+spec.claim_id+'/execution.py'];files=fixed+[f'claims/{d}/{kind}.json' for d in spec.dependencies for kind in ['registration','certificate']]
for f in files+['generated/engineering/novel_translation_addendum_validator_v1.py','claims/'+spec.claim_id+'/certificate.json']:
 p=stage/f;p.parent.mkdir(parents=True,exist_ok=True);raw=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f])
 if p.exists():assert p.read_bytes()==raw,f
 else:p.write_bytes(raw)
manifest=build_source_manifest(stage,[stage/f for f in files]);cert=json.load(open(stage/'claims'/spec.claim_id/'certificate.json'));assert manifest.manifest_hash==cert['source_manifest_hash'];program=Program(spec,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
for name,value in [('original_program',expected),('spec',dataclasses.asdict(spec)),('program_manifest',canonical_value(manifest)),('ledger',canonical_value(consciousness_placebo_protocol()))]:(w/f'crossprotocol2148_{name}.json').write_text(json.dumps(value,indent=2)+'\n')
print('PASS original256programme and complete decay ledger and',len(files),'manifestfiles')
