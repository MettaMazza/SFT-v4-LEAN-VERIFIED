from pathlib import Path
import sys,json,dataclasses,subprocess
w=Path('work');stage=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.synthesis;sft.synthesis.__path__=[str((stage/'sft/synthesis').resolve())]+list(sft.synthesis.__path__)
from sft.synthesis.prior_identity_laws_v1 import POSITIVE as spec,SynthesisProgram as Program,positive_observable_boundary
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';files=['sft/synthesis/prior_identity_laws_v1.py','sft/synthesis/prior_identity_execution_v1.py','sft/physics/structural_constants.py','census/cross_branch_synthesis_prior_input_v1.json','claims/'+spec.claim_id+'/execution.py']
rows=json.load(open(stage/'census/claims.json'))['claims']
for d in spec.dependencies:
 wanted=next(row['receipt_hash']for row in rows if row['claim_id']==d);matches=[]
 paths=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','ls-tree','-r','--name-only',pin,'claims/'+d],text=True).splitlines()
 for f in paths:
  if Path(f).name.startswith('certificate') and f.endswith('.json'):
   raw=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f])
   if json.loads(raw).get('engine_receipt_hash')==wanted:matches.append(f)
 assert len(matches)==1,(d,matches)
 files.extend(['claims/'+d+'/registration.json',matches[0]])
for f in files+['generated/synthesis/prior_identity_validator_v1.py','claims/'+spec.claim_id+'/certificate.json']:
 p=stage/f;p.parent.mkdir(parents=True,exist_ok=True);raw=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f])
 if p.exists():assert p.read_bytes()==raw,f
 else:p.write_bytes(raw)
manifestStage=w/"positiveboundary2156_manifest_source"
for f in files:
 p=manifestStage/f;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes((stage/f).read_bytes())
manifest=build_source_manifest(manifestStage,[manifestStage/f for f in files]);cert=json.load(open(stage/'claims'/spec.claim_id/'certificate.json'));assert manifest.manifest_hash==cert['source_manifest_hash'];program=Program(spec,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
for name,value in [('original_program',expected),('spec',dataclasses.asdict(spec)),('program_manifest',canonical_value(manifest)),('ledger',canonical_value(positive_observable_boundary()))]:(w/f'positiveboundary2156_{name}.json').write_text(json.dumps(value,indent=2)+'\n')
print('PASS original256programme and seven period rows;',len(files),'manifest files')
