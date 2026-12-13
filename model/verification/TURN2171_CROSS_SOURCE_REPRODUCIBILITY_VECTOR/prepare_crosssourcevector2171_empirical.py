from pathlib import Path
import json,sys,platform,hashlib
w=Path('work');stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__=[str(stage/'sft/chemistry')]+list(sft.chemistry.__path__)
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
from sft.chemistry.valid_001_012_laws_v2 import SPECS
from sft.chemistry.valid_001_012_external_v2 import check
cid='SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010';original=json.load(open(stage/'claims'/cid/'empirical_validation.json'));cert=json.load(open(stage/'claims'/cid/'certificate.json'));assert original['validated_seal_hash']==cert['derivation_seal_hash']
before=canonical_value(snapshot_protected_tree(stage));files=json.load(open(w/'crosssourcevector2171_member_files.json'))
config=dict(before=before,after=before,derivation_seal=cert['derivation_seal_hash'],host=platform.system()or'host',implementation=platform.python_implementation(),registry_path=str(stage/'census/chemistry_valid_001_012_dependency_registry_v2.json'),vector_path=str(stage/'experiments/external_sources/chemistry/valid_001_012_complete_empirical_vector_v2.json'),files=[dict(relative_path=x['path'],path=str(stage/x['path']))for x in files])
(w/'crosssourcevector2171_empirical_input.json').write_text(json.dumps(config,indent=2)+'\n');original.pop('claim_id');(w/'crosssourcevector2171_empirical_expected.json').write_text(json.dumps(original,indent=2)+'\n');checked=canonical_value(check(stage,SPECS[cid]));(w/'crosssourcevector2171_check_expected.json').write_text(json.dumps(checked,indent=2)+'\n');config['mode']='check';(w/'crosssourcevector2171_check_input.json').write_text(json.dumps(config,indent=2)+'\n');print('Prepared original full empirical receipt, source-check reconstruction and actual protected-tree snapshot',flush=True)
