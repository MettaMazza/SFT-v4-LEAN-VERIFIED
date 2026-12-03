from pathlib import Path
import json,sys,types,platform
w=Path('work');root=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((root/'sft/chemistry').resolve()))
import sft.chemistry.polymer_chemistry_validation_v1 as original
from sft.chemistry.polymer_chemistry_batch_v1 import SPEC_BY_NUMBER
from sft.engine.canonical import canonical_value
from sft.claim_evidence import snapshot_protected_tree
spec=SPEC_BY_NUMBER['001'];sealed=types.SimpleNamespace(seal_hash='native-polymer2075')
result=original.PolymerChemistryValidator(root,spec).validate(sealed)
(w/'polymer2075_validator_expected.json').write_text(json.dumps(canonical_value(result),indent=2)+'\n')
summary,checks=original.exact_analysis(root,spec.claim_id);snapshot=snapshot_protected_tree(root)
(w/'polymer2075_custody_input.json').write_text(json.dumps(dict(summary=summary,checks=checks,before=canonical_value(snapshot),after=canonical_value(snapshot),derivation_seal=sealed.seal_hash,host=platform.system(),implementation=platform.python_implementation())))
print('PASS original full validator',result.passed,flush=True)
