from pathlib import Path
import sys,json,platform
from types import SimpleNamespace
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.social_collective_systems.empirical_program import SOCIAL_SPECS,BlindSocialBoundaryValidator
from sft.physics import generated_empirical_law as e
from sft.engine.canonical import canonical_value
spec=next(x for x in SOCIAL_SPECS if x.claim_id=='SFT-SOCIAL-MEDICINE-PUBLIC-HEALTH-HANDOFF-001');snapshots=[];original=e.snapshot_protected_tree
# Recording wrapper returns the exact original snapshot unchanged.
def capture(root):
 value=original(root);snapshots.append(canonical_value(value));return value
e.snapshot_protected_tree=capture
import shutil
local_root=Path('/Users/dolltrading/Documents/Codex/2026-10-26/p/work/pinned_authority1650/ernos-labs-sft-platform')
snapshot=local_root/spec.source_snapshot_path;snapshot.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(w/'pinned1820'/spec.source_snapshot_path,snapshot)
result=BlindSocialBoundaryValidator(local_root,spec).validate(SimpleNamespace(seal_hash='native-socialmedicinepublichealthhandoff1820'))
assert len(snapshots)==2
(w/'socialmedicinepublichealthhandoff1820_empirical_expected.json').write_text(json.dumps(canonical_value(result),indent=2)+'\n')
p=w/'pinned1820'/spec.source_snapshot_path
(w/'socialmedicinepublichealthhandoff1820_empirical_input.json').write_text(json.dumps(dict(path=spec.source_snapshot_path,row=json.loads(p.read_text()),before=snapshots[0],after=snapshots[1],derivation='native-socialmedicinepublichealthhandoff1820',host=platform.system(),implementation=platform.python_implementation()),indent=2)+'\n')
(w/'socialmedicinepublichealthhandoff1820_registration_expected.json').write_text(json.dumps(e.experiment_registration_record(spec),indent=2)+'\n')
print('Original full empirical validator',result.passed,'messages',len(result.measurements),'fields',len(canonical_value(result)))
