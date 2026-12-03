from pathlib import Path
import sys,json,platform
from types import SimpleNamespace
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str(root/'sft/physics')]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_empirical_validation_v1 import VacuumInertiaDriveFamilyMeasurementValidator
from sft.claim_evidence.hostile import snapshot_protected_tree
from sft.engine.canonical import canonical_value
from sft.physics.generated_empirical_law import BlindExternalMeasurementValidator
from sft.physics.vacuum_inertia_drive_family_empirical_v1 import SPEC
seal='native-vacuum2100-sealed-entry';before=snapshot_protected_tree(root);sealed=SimpleNamespace(seal_hash=seal);base=BlindExternalMeasurementValidator(root,SPEC).validate(sealed);full=VacuumInertiaDriveFamilyMeasurementValidator(root).validate(sealed);after=snapshot_protected_tree(root);assert before==after
(w/'vacuum2100_measurement_input.json').write_text(json.dumps(dict(seal=seal,host=platform.system()or'registered-host',implementation=platform.python_implementation(),before=canonical_value(before),after=canonical_value(after)),indent=2)+'\n')
(w/'vacuum2100_original_base_validation.json').write_text(json.dumps(canonical_value(base),indent=2)+'\n');(w/'vacuum2100_original_full_validation.json').write_text(json.dumps(canonical_value(full),indent=2)+'\n');print('PASS original sealed base/full measurement',base.passed,full.passed,len(before.file_hashes),'protected files',flush=True)
