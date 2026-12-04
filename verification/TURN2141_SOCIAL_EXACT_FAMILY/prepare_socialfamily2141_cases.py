from pathlib import Path
import json,sys,hashlib,copy,platform,types
w=Path('work');stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.social;sft.social.__path__=[str(stage/'sft/social')]+list(sft.social.__path__)
import sft.social.exact_return_external_v1 as source
from sft.engine.canonical import canonical_value
from sft.claim_evidence import snapshot_protected_tree
base={x['path']:Path(x['file']).read_bytes()for x in json.load(open(w/'socialfamily2141_source_files.json'))}
paths=[source.DIR+'/'+'observations.json'];seal=json.load(open(stage/'claims'/source.CLAIM/'certificate.json'))['derivation_seal_hash']
hashb=lambda b:'sha256:'+hashlib.sha256(b).hexdigest()
records=[];empirical=[]
for name in ['original','identity_hash','content_present','content_zero','unregistered','source_bytes','missing_required','fragment_absent','last_duplicate']:
 files=dict(base)
 def read(p):return json.loads(files[p])
 def save(p,v):files[p]=(json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode()
 payload=read(paths[0]);identity_path=payload['target_identity_registration_path'];identity=read(identity_path)
 if name=='identity_hash':payload['target_identity_registration_hash']='sha256:changed';save(paths[0],payload)
 if name in ['content_present','content_zero']:
  identity['target_content_present']=True if name=='content_present'else 0;save(identity_path,identity);payload['target_identity_registration_hash']=hashb(files[identity_path]);save(paths[0],payload)
 if name=='unregistered':payload['documents'][0]['openalex_id']='not-registered';save(paths[0],payload)
 if name=='source_bytes':p=payload['documents'][0]['snapshot_path'];files[p]+=b'changed'
 if name=='missing_required':payload['documents']=[r for r in payload['documents']if r['openalex_id']!='W3209182915'];save(paths[0],payload)
 if name in ['fragment_absent','last_duplicate']:
  row=next(r for r in payload['documents']if r['openalex_id']=='W3209182915');changed=dict(row);changed['snapshot_path']='synthetic/changed.txt';files[changed['snapshot_path']]=json.dumps({'title':'No registered observation fragment','abstract_inverted_index':None}).encode();changed['snapshot_hash']=hashb(files[changed['snapshot_path']])
  if name=='fragment_absent':payload['documents']=[changed if r['openalex_id']=='W3209182915'else r for r in payload['documents']]
  else:payload['documents'].append(changed)
  save(paths[0],payload)
 root=(w/'socialfamily2141_cases'/name).resolve();metadata=[]
 for path,b in files.items():
  p=root/path;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);metadata.append(dict(path=path,file=str(p)))
 json_paths=paths+[read(p)['target_identity_registration_path']for p in paths]
 try:expected={'ok':canonical_value(source.source(root))}
 except Exception as e:expected={'error':str(e)}
 word_paths=[r['snapshot_path']for r in read(paths[0])['documents']];records.append(dict(name=name,files=metadata,json_paths=json_paths,word_paths=word_paths,expected=expected))
 if name=='original':
  for p in ['census','receipts/engine/model_admitted']:(root/p).mkdir(parents=True,exist_ok=True)
  before=snapshot_protected_tree(root);value=source.BlindSocialExternalValidator(root).validate(types.SimpleNamespace(seal_hash=seal));after=snapshot_protected_tree(root);assert value.passed
  empirical.append(dict(name='original',files=metadata,json_paths=json_paths,word_paths=word_paths,seal=seal,host=platform.system(),implementation=platform.python_implementation(),before=canonical_value(before),after=canonical_value(after),expected=canonical_value(value)))
  target=source.source(root);real=source.source
  try:
   source.source=lambda _:(target[0]+'__changed',*target[1:]);value=source.BlindSocialExternalValidator(root).validate(types.SimpleNamespace(seal_hash=seal));assert not value.passed
  finally:source.source=real
  empirical.append(dict(empirical[0],name='changed_label_resolved_control',resolved_target=canonical_value((target[0]+'__changed',*target[1:])),expected=canonical_value(value)))
(w/'socialfamily2141_source_cases.json').write_text(json.dumps(records,indent=2)+'\n');(w/'socialfamily2141_empirical_cases.json').write_text(json.dumps(empirical,indent=2)+'\n')
corpora=[]
for row in json.loads(base[paths[0]])['documents']:
 data=json.loads(base[row['snapshot_path']]);corpora.append(dict(path=row['snapshot_path'],expected=" ".join((str(data.get("title") or "")," ".join((data.get("abstract_inverted_index") or {}).keys())))))
(w/'socialfamily2141_words_expected.json').write_text(json.dumps(corpora,indent=2)+'\n')
print('Prepared',len(records),'source cases and',len(empirical),'full validation cases; original full empirical PASS')
