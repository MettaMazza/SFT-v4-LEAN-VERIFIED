from pathlib import Path
import sys,json,copy,tempfile,hashlib
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__=[str(root/'sft/chemistry')]+list(sft.chemistry.__path__)
from sft.chemistry.smithium_return_external_v1 import _source_derived_target,REGISTRY_PATH
registry=json.loads((root/REGISTRY_PATH).read_text());cases=[]
try:
 original_result=dict(status='ok',value=_source_derived_target(root))
except (ValueError,KeyError,TypeError)as e:
 original_result=dict(status='error',exception=type(e).__name__,message=str(e))
(w/'smithium2119_original_target_replay.json').write_text(json.dumps(original_result,indent=2)+'\n')
# Guard-consistent synthetic registry exercises branches downstream of the
# original pinned hash rejection. It is not substituted for the original replay.
for d in registry['support_documents']:
 d['snapshot_hash']='sha256:'+hashlib.sha256((root/d['snapshot_path']).read_bytes()).hexdigest()

mutations=[('original',lambda r:None),('schema',lambda r:r.update(schema='changed')),('target',lambda r:r.update(target_id='changed')),('document_count',lambda r:r.update(support_documents=r['support_documents'][:-1])),('document_type',lambda r:r['support_documents'].__setitem__(0,'changed')),('source_hash',lambda r:r['support_documents'][0].update(snapshot_hash='changed')),('feature_count',lambda r:r.update(ordered_feature_extractions=r['ordered_feature_extractions'][:-1])),('feature_keys',lambda r:r['ordered_feature_extractions'][0].update(extra='changed')),('unknown_document',lambda r:r['ordered_feature_extractions'][0].update(document='changed')),('fragment',lambda r:r['ordered_feature_extractions'][0].update(required_fragment='This exact fragment is deliberately absent 2119.')),('status_keys',lambda r:r['preserved_result_classes'].pop('adverse')),('status_absent',lambda r:r['preserved_result_classes'].update(absent=[])),('status_favorable',lambda r:r['preserved_result_classes'].update(favorable_correspondence=[])),('status_unresolved',lambda r:r['preserved_result_classes'].update(unresolved=[]))]
with tempfile.TemporaryDirectory(prefix='smithium2119-source-')as tmp:
 t=Path(tmp);p=t/REGISTRY_PATH;p.parent.mkdir(parents=True)
 for d in registry['support_documents']:
  q=t/d['snapshot_path'];q.symlink_to(root/d['snapshot_path'])
 for name,mutate in mutations:
  r=copy.deepcopy(registry);mutate(r);p.write_text(json.dumps(r,ensure_ascii=False))
  try:
   result=_source_derived_target(t);out=dict(status='ok',value=result)
  except (ValueError,KeyError,TypeError)as e:out=dict(status='error',exception=type(e).__name__,message=str(e))
  assert (out['status']=='ok')==(name=='original'),(name,out)
  cases.append(dict(name=name,fixture='synthetic guard-consistent registry, not original replay',registry=r,expected=out))
(w/'smithium2119_source_cases.json').write_text(json.dumps(cases,ensure_ascii=False,indent=2)+'\n');print('Recorded exact original replay and synthetic downstream success/13guard outcomes; original V3 unchanged')
