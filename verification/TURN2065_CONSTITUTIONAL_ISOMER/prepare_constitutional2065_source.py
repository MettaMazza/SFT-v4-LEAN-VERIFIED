from pathlib import Path
import ast,subprocess,json,hashlib,sys,dataclasses
w=Path('work');stage=w/'pinned1312';repo='/Volumes/One Touch/ernos-labs-sft-platform';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';cid='SFT-CHEM-CONSTITUTIONAL-ISOMER-ENUMERATION-004';manifest={}
def fetch(rel, expected=None):
 p=stage/rel
 if expected is not None and p.exists():
  h=hashlib.sha256()
  with p.open("rb") as f:
   for b in iter(lambda:f.read(1024*1024),b""):h.update(b)
  if "sha256:"+h.hexdigest()==expected:
   manifest[rel]={"path":rel,"sha256":h.hexdigest()};return p
 b=subprocess.check_output(['git','-C',repo,'show',pin+':'+rel]);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);manifest[rel]={'path':rel,'sha256':hashlib.sha256(b).hexdigest()};return p
for name in ['execution.py','certificate.json','independent_validator.py']:fetch('claims/'+cid+'/'+name)
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__=[str((stage/'sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.computational_chemistry_batch_v1 import SPECS_BY_NUMBER,AUTHORITIES,SOURCE_ARTIFACTS
from sft.chemistry.computational_chemistry_validation_v1 import ComputationalChemistryValidator
from sft.chemistry.generated_observational_law import GeneratedObservationalChemistryProgram
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
from sft.claim_evidence import snapshot_protected_tree
from types import SimpleNamespace
spec=SPECS_BY_NUMBER['004'];spec.validate();cert=json.loads((stage/'claims'/cid/'certificate.json').read_text())
fixed=('sft/chemistry/computational_chemistry_batch_v1.py','sft/chemistry/computational_chemistry_validation_v1.py','sft/chemistry/computational_chemistry_laws_v1.py','sft/chemistry/generated_law.py','sft/chemistry/generated_observational_law.py','sft/physics/generated_empirical_law.py',*(p for p,_ in AUTHORITIES),*(p for p,_ in SOURCE_ARTIFACTS),'claims/'+cid+'/execution.py');files=tuple(dict.fromkeys(fixed));actual_manifest=build_source_manifest(stage,[stage/f for f in files]);(w/'constitutional2065_manifest_diagnostic.json').write_text(json.dumps(dict(actual=canonical_value(actual_manifest),expected=cert['source_manifest_hash'],imports={k:getattr(v,'__file__',None) for k,v in sys.modules.items() if k.startswith('sft.chemistry.computational_chemistry')}),indent=2));runtime_source_hash=actual_manifest.manifest_hash
(w/'constitutional2065_spec.json').write_text(json.dumps(dataclasses.asdict(spec),indent=2)+'\n')
program=GeneratedObservationalChemistryProgram(spec,runtime_source_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates);expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'));(w/'constitutional2065_original_program.json').write_text(json.dumps(expected,indent=2)+'\n')
(w/'constitutional2065_source_pin.json').write_text(json.dumps(dict(commit=pin,runtime_source_manifest_hash=runtime_source_hash,execution_files=list(files),files=list(manifest.values())),indent=2)+'\n');print(runtime_source_hash)
