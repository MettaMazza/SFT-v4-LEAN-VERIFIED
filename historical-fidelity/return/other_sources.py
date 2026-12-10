"""Follow delegated validators without executing archived programs."""
import ast,io,json,re,zipfile,collections,copy
import label_sources as L
from versions import digest
from pathlib import Path
here=L.here
mapping=L.read('other-lean.json')
def evidence():
 for p in ['other_sources.py','other-lean.json','other-evidence.json']:yield here/p
 for m in mapping.values():yield L.root/m['log']
 for x in L.read('other-evidence.json'):yield L.root/x['lean_guard']
def audit():
 paths=sorted({m['module'] for m in mapping.values()}|{x['lean_guard'] for x in L.read('other-evidence.json')})
 return ''.join('import '+p[:-5].replace('/','.')+'\n' for p in paths)+''.join('#print axioms '+m['namespace']+'.completeTargetLabels\n' for m in mapping.values())
def replay(lean):
 assert lean(here/'OtherLabelAudit.lean').decode().splitlines()==list(map(L.report,mapping.values()))
def field(s,key):
 return json.loads(re.search('^def '+key+r' : String := (".*")$',s,re.M)[1])
def lean(k,m,v):
 for key in ['module','log']:assert digest((L.root/m[key]).read_bytes())=='sha256:'+m[key+'_sha256']
 assert m['registry_receipt']==v['registry_receipt']
 assert (L.root/m['log']).read_text().splitlines()[m['line']-1]==L.report(m)
 s=(L.root/m['module']).read_text()
 assert 'namespace '+m['namespace'] in s and field(s,'claimId')==k
 if m['namespace']=='SFT.Physics.LeptonExperiment':
  pred=(L.root/'SFT/Physics/LeptonPrediction.lean').read_text()
  assert '.label "prediction" "physical-observation" expectedLabel' in pred and '.emit "prediction"' in pred
 else:
  pred=s
  assert 'def program := ObservationPrediction.predictionProgram experimentId expectedLabel' in s
 label=field(pred,'expectedLabel')
 literal=re.search(r'^def targetRows : List TargetRow := (.*)$',s,re.M)[1]
 rows=json.loads(literal.replace('⟨','[').replace('⟩',']'))
 assert rows and all(r[3]==label for r in rows)
 assert 'observedLabel = ['+','.join(['expectedLabel']*len(rows))+'] := rfl' in s
 return dict(snapshot=field(s,'sourcePath'),snapshot_hash=field(s,'snapshotHash'),comparisons=[
  dict(target_id=t,source_id=i,source_locator=l,predicted=label,observed=o,passed=True) for t,i,l,o in rows])
def imports(t):
 return {a.asname or a.name:n.module.replace('.','/')+'.py' for n in ast.walk(t) if isinstance(n,ast.ImportFrom) and n.module for a in n.names}
def route(raw,k,m,wrapper,v,decl):
 path=m['execution'];mod=m['validator']
 wt=ast.parse(raw(wrapper));t=ast.parse(raw(path));vt=ast.parse(raw(mod))
 if wrapper!=path:assert path in imports(wt).values()
 assert mod in imports(t).values()
 [expr]=[x.value for x in ast.walk(t) if isinstance(x,ast.keyword) and x.arg=='empirical_validator']
 [paths]=[x.value for x in ast.walk(t) if isinstance(x,ast.Assign) and ast.unparse(x.targets[0])=='source_files']
 files=[]
 for n in paths.elts:
  if ast.unparse(n) in ['execution_file',"root / f'claims/{claim_id}/execution.py'","root / f'claims/{CLAIM_ID}/execution.py'"]:files.append(wrapper)
  else:
   assert isinstance(n,ast.BinOp) and isinstance(n.op,ast.Div) and ast.unparse(n.left)=='root'
   files.append(ast.literal_eval(n.right))
 missing=sorted({wrapper,path,mod,L.common}-set(files))
 manifest=L.identity([dict(path=p,content_hash=digest(raw(p))) for p in sorted(files)])
 assert manifest==json.loads(raw(v.get('registry_certificate','claims/'+k+'/certificate.json')))['source_manifest_hash']
 guard=m['module'].replace('Experiment.lean','Validation.lean')
 body=(L.root/guard).read_text()
 if 'def validateExternal' in body:entry='validateExternalWithin' if 'def validateExternalWithin' in body else 'validateExternal'
 elif 'def terminalWithin ' in body:entry='terminalWithin'
 elif m['kind']=='direct':entry='validate'
 else:
  guard=m['module'].replace('Experiment.lean','External.lean')
  body=(L.root/guard).read_text();entry='validate'
 start=body.index('def '+entry+' ')
 out=dict(lean_guard=guard,lean_line=body.count('\n',0,start)+1,lean_guard_sha256=digest(body.encode()),
          lean_entry=body[start:].split('\n\n')[0],omitted_from_manifest={f:digest(raw(f)) for f in missing},wrapper=wrapper,execution=path,dispatch=ast.unparse(expr),dispatch_line=expr.lineno,validator=mod,manifest=manifest,kind=m['kind'])
 snap=raw(decl['snapshot']);assert digest(snap)==decl['snapshot_hash']
 label=decl['comparisons'][0]['predicted']
 if m['kind']=='direct':
  assert ast.unparse(expr)=='BlindExternalMeasurementValidator(root, SPEC)' and imports(t)['BlindExternalMeasurementValidator']==L.common
  spec=L.assigned(vt,'SPEC')
  assert ast.literal_eval(L.assigned(vt,'OBSERVATION_LABEL'))==label
  assert ast.unparse(L.argument(spec,13,'expected_observation_label'))=='OBSERVATION_LABEL'
  targets=L.calls(spec,'ExternalTargetRow')
  assert len(targets)==4 and all(ast.unparse(x.args[3])=='OBSERVATION_LABEL' for x in targets)
  assert [[ast.literal_eval(z) for z in x.args[:3]] for x in targets]==[[c[a] for a in ['target_id','source_id','source_locator']] for c in decl['comparisons']]
  grammar='generated/physics/landauer_demon_empirical_validator_v1.py'
  assert grammar in raw(path).decode() and '== 256' in raw(grammar).decode()
  out.update(check_line=spec.lineno,guard='The empirical wrapper calls the common comparator directly. The separate grammar validator checks a 256-candidate census. All four targets reuse OBSERVATION_LABEL.',grammar=grammar)
  return out
 assert imports(vt)['BlindExternalMeasurementValidator']==L.common
 [cls]=[n for n in vt.body if isinstance(n,ast.ClassDef) and n.name==m['validator_class']]
 fn=L.one(cls,'validate');check=L.one(vt,m['check'])
 [compare]=L.calls(fn,'BlindExternalMeasurementValidator')
 assert any(isinstance(n,ast.Raise) for n in ast.walk(fn))
 if 'VALIDATOR_BY_ID' in ast.unparse(expr):
  table=L.assigned(vt,'VALIDATOR_BY_ID')
  if isinstance(table,ast.Dict):
   def constant(key):
    if isinstance(key,ast.Constant):return key.value
    if key.id in imports(vt):return ast.literal_eval(L.assigned(ast.parse(raw(imports(vt)[key.id])),key.id))
    return ast.literal_eval(L.assigned(vt,key.id))
   [branch]=[b for a,b in zip(table.keys,table.values) if constant(a)==k]
  else:
   assert isinstance(table,ast.DictComp);branch=table.value
  assert cls.name in ast.unparse(branch)
  out['dispatch_branch']=ast.unparse(branch)
 else:assert cls.name in ast.unparse(t)
 assert check.name in ast.unparse(fn) or check.name in out.get('dispatch_branch','')
 out.update(check_line=check.lineno,check=check.name,guard=ast.get_source_segment(raw(mod).decode(),fn),guard_line=fn.lineno,comparison_line=compare.lineno)
 if m['kind']=='stored classification':
  assert 'complete_classification' in ast.unparse(check)
  labels=json.loads(snap)['complete_classification']
  [key]=[key for key,x in labels.items() if x==label]
  assert repr(key) in out['dispatch_branch']
  out['classification_key']=key
 return out
def build(raw,versions):
 others={x['id']:x for x in L.read('label-evidence.json')['rows'] if not x['shared_declaration_checked']}
 assert others.keys()==mapping.keys() and len(mapping)==53
 result=[]
 with zipfile.ZipFile(io.BytesIO(raw(versions['archive']))) as old:
  for k,m in mapping.items():
   x=others[k];v=versions['claims'][k];decl=lean(k,m,v)
   path='claims/'+k+'/empirical_validation.json'
   current=json.loads(raw(path));changed='registry_certificate' in v
   frozen=json.loads(old.read(path)) if changed else current
   detail=route(raw,k,m,x['wrapper'],v,decl)
   assert len(decl['comparisons'])==x['printed_lines']
   generations=[(frozen,'claims/'+k+'/certificate.json')]
   if changed:generations.append((current,v['registry_certificate']))
   for data,cp in generations:
    cert=json.loads(raw(cp))
    assert data['validated_seal_hash']==cert['derivation_seal_hash']
    assert L.identity({a:b for a,b in data.items() if a!='claim_id'})==cert['empirical_validation_hash']
    L.bind(data,decl,cert.get('measurement_receipt_hash',data['measurement_receipt_hash']))
   detail['generations']=len(generations)
   result.append(dict(id=k,flagged=x['flagged'],frozen_receipt=frozen['measurement_receipt_hash'],current_receipt=current['measurement_receipt_hash'],**detail,**decl))
 assert sum(len(x['comparisons']) for x in result)==126
 return result
def verify(raw,versions):
 assert __debug__ and audit()==(here/'OtherLabelAudit.lean').read_text()
 data=build(raw,versions);assert data==L.read('other-evidence.json')
 saved=L.read('label-history.json')
 assert history({k:x['completion'] for k,x in saved.items()})==saved and len(saved)==176
 print('176 historical comparison records checked',collections.Counter(x['experiment_hash_in_completion'] for x in saved.values()))
 assert sum(x['generations'] for x in data)==102
 assert sum(bool(x['omitted_from_manifest']) for x in data)==1
 rejected=0
 for x in data:
  original=json.loads(raw('claims/'+x['id']+'/empirical_validation.json'))
  for key in ['target_id','source_id','source_locator','observed','predicted','snapshot_hash']:
   changed=copy.deepcopy(x)
   if key=='snapshot_hash':changed[key]+='x'
   else:changed['comparisons'][0][key]+='x'
   try:L.bind(original,changed,x['current_receipt'])
   except AssertionError:rejected+=1
   else:raise ValueError((x['id'],key))
 assert rejected==318
 print('318 altered comparison inputs rejected')
 print('53 delegated or alternate bindings, 102 measurement receipts and 53 saved equality reports checked')

def history(paths):
 rows={}
 for k,m in {**L.read('label-lean.json'),**mapping}.items():
  p=paths[k];doc=json.loads((L.root/p).read_text())
  assert doc['source_commit']=='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
  if 'entries' in doc:[doc]=[x for x in doc['entries'] if x['claim_id']==k]
  assert doc['claim_id']==k
  report=doc.get('empirical_report',doc.get('empirical_comparison'))
  if 'validation_report' in doc:report='verification/'+doc['validation_report']
  value=json.loads((L.root/report).read_text()) if report else doc['full_native_empirical_comparison']
  if isinstance(value,str):assert value.startswith('PASS')
  else:
   assert value['status']=='PASS'
   assert any(value.get(t) is True for t in ['all_empirical_fields_and_hashes_match','all_validation_fields_and_hashes_match','complete_measurement_record_and_validation_match','empirical_receipt_all_fields_equal'])
  hashes=doc.get('lean_source_sha256',{})
  saved=hashes.get(m['module'],hashes.get(Path(m['module']).stem))
  status='unlisted' if saved is None else ('same' if saved.removeprefix('sha256:')==m['module_sha256'] else 'different')
  rows[k]=dict(completion=p,completion_hash=digest((L.root/p).read_bytes()),comparison=report or p,
               comparison_hash=digest((L.root/(report or p)).read_bytes()),experiment_hash_in_completion=status,
               historical_result=value if isinstance(value,str) else value['status'])
 return rows
def historical_files():
 yield here/'label-history.json'
 for r in L.read('label-history.json').values():
  yield L.root/r['completion']
  yield L.root/r['comparison']
