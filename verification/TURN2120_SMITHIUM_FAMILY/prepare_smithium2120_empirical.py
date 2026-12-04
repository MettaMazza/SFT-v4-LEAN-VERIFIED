from pathlib import Path
import sys,json,copy,hashlib,platform,types
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__=[str(root/'sft/chemistry')]+list(sft.chemistry.__path__)
from sft.chemistry.smithium_return_external_v1 import BlindSmithiumExternalValidator,REGISTRY_PATH
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
cid='SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001';seal=json.loads((root/'claims'/cid/'certificate.json').read_text())['derivation_seal_hash'];sealed=types.SimpleNamespace(seal_hash=seal)
registry=json.loads((root/REGISTRY_PATH).read_text());fixture=(w/'smithium2120_downstream_fixture').resolve();p=fixture/REGISTRY_PATH;p.parent.mkdir(parents=True,exist_ok=True)
for d in registry['support_documents']:
 q=fixture/d['snapshot_path']
 if not q.exists():q.symlink_to(root/d['snapshot_path'])
 d['snapshot_hash']='sha256:'+hashlib.sha256((root/d['snapshot_path']).read_bytes()).hexdigest()
for relative in ['census','receipts/engine/model_admitted']:(fixture/relative).mkdir(parents=True,exist_ok=True)
records=[]
for name in ['success','changed_feature_label']:
 current=copy.deepcopy(registry)
 if name=='changed_feature_label':current['ordered_feature_extractions'][0]['normalized_feature']+='__changed'
 raw=json.dumps(current,ensure_ascii=False);p.write_text(raw);before=snapshot_protected_tree(fixture);value=BlindSmithiumExternalValidator(fixture).validate(sealed);after=snapshot_protected_tree(fixture)
 assert value.passed==(name=='success')
 records.append(dict(name=name,fixture='synthetic guard-consistent registry, not original replay',registry_raw=raw,seal=seal,host=platform.system(),implementation=platform.python_implementation(),before=canonical_value(before),after=canonical_value(after),expected=canonical_value(value)))
(w/'smithium2120_empirical_cases.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n');print('Original validator downstream fixtures:',[(x['name'],x['expected']['passed'])for x in records])
