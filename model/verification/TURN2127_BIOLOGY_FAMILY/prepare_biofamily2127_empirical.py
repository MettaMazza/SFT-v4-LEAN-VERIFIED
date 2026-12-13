from pathlib import Path
import sys,json,platform,types
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.biology;sft.biology.__path__=[str(root/'sft/biology')]+list(sft.biology.__path__)
import sft.biology.prior_mechanisms_external_v1 as source
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
cid=source.CLAIM_ID
seal=json.loads((root/'claims'/cid/'certificate.json').read_text())['derivation_seal_hash']
fixture=(w/'biofamily2127_downstream_fixture').resolve()
for relative in ['census','receipts/engine/model_admitted']:(fixture/relative).mkdir(parents=True,exist_ok=True)
# Isolate only the already recorded raw-snapshot guard failure; retain the actual extraction body.
validate=source.validate_sources
source.validate_sources=lambda _:None
try:target=source._source_derived_target(root)
finally:source.validate_sources=validate
(w/'biofamily2127_downstream_target_expected.json').write_text(json.dumps(canonical_value(target),indent=2)+'\n')
original=source._source_derived_target;records=[]
try:
 for name in ['success','changed_feature_label']:
  t=target if name=='success' else (target[0]+'__changed',target[1],target[2])
  source._source_derived_target=lambda _,t=t:t
  before=snapshot_protected_tree(fixture);value=source.BlindPriorMechanismsExternalValidator(fixture).validate(types.SimpleNamespace(seal_hash=seal));after=snapshot_protected_tree(fixture)
  assert value.passed==(name=='success')
  records.append(dict(name=name,fixture='guard-isolated downstream comparison; not original empirical replay',target=canonical_value(t),seal=seal,host=platform.system(),implementation=platform.python_implementation(),before=canonical_value(before),after=canonical_value(after),expected=canonical_value(value)))
finally:source._source_derived_target=original
(w/'biofamily2127_empirical_cases.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n')
print('Prepared exact downstream extraction and two full validator cases; raw original rejection retained')

(w/'biofamily2127_prediction_program_expected.json').write_text(json.dumps(canonical_value(source.prediction_program_document()),indent=2)+'\n')
