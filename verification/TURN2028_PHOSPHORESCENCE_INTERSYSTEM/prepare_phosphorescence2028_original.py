from pathlib import Path
import json,sys,dataclasses
from types import SimpleNamespace
w=Path('work');stage=w/'pinned_raman2025';cid='SFT-CHEM-PHOSPHORESCENCE-INTERSYSTEM-011';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()))
sys.path.insert(0,str((w/'accuracy1162_testdeps').resolve()))
sys.path.insert(0,str((w/'selectivity2009_env/lib/python3.9/site-packages').resolve()))
sys.path.insert(0,"/Volumes/One Touch/SFT native runtime/raman2025_python")
import sft.chemistry;sft.chemistry.__path__=[str((stage/'sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.photoluminescence_family_batch_v1 import PHOSPHORESCENCE_SPEC as spec
from sft.chemistry.generated_observational_law import GeneratedObservationalChemistryProgram
from sft.chemistry.photoluminescence_family_validation_v1 import PhosphorescenceValidator
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
from sft.engine.source import build_source_manifest
pin=json.loads((w/'phosphorescence2028_source_pin.json').read_text());source=build_source_manifest(stage,[stage/p for p in pin['entry_execution_files'][cid]]).manifest_hash;certificate=json.loads((stage/'claims'/cid/'certificate.json').read_text());p=GeneratedObservationalChemistryProgram(spec,source);c=p.generate_candidates();d=tuple(p.decide_candidate(x)for x in c.candidates)
out=canonical_value(dict(registration=p.registration,census=c,decisions=d,closure=p.closure_evidence(d),controls=p.run_controls(),unknown_id='StopIteration'))
(w/'phosphorescence2028_spec.json').write_text(json.dumps(dataclasses.asdict(spec),indent=2)+'\n');(w/'phosphorescence2028_original_program.json').write_text(json.dumps(out,indent=2)+'\n')
for rel in ['census','receipts/engine/model_admitted']:
 p=stage/rel
 if not p.exists():
  p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to((w/'v3-runtime500'/rel).resolve(),target_is_directory=True)
before=snapshot_protected_tree(stage);result=PhosphorescenceValidator(stage).validate(SimpleNamespace(seal_hash='native-phosphorescence2028'));after=snapshot_protected_tree(stage);assert result.passed and before==after
out=canonical_value(result);(w/'phosphorescence2028_original_empirical.json').write_text(json.dumps(out,indent=2)+'\n');(w/'phosphorescence2028_original_report.json').write_text(json.dumps(dict(status='PASS',candidates=len(c.candidates),fields=len(out),messages=len(result.measurements),protected_tree_unchanged=True,source_manifest_hash=source),indent=2)+'\n');print('PASS original',len(c.candidates),'candidates,',len(out),'empirical fields,',len(result.measurements),'messages')
