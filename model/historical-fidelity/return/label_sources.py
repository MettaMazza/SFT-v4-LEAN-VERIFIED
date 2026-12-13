"""Trace shared label declarations and authenticate the two stored comparison payloads.
Only parse archived Python as syntax. Never execute the archived programs.
"""
import ast,collections,functools,io,json,re,zipfile
from pathlib import Path
from versions import canonical,digest
here=Path(__file__).resolve().parent
common='sft/physics/generated_empirical_law.py'
measured='sft/physics/measured_value.py'
def identity(x):return digest(canonical(x))
def assigned(tree,key):
 [v]=[n.value for n in tree.body if isinstance(n,ast.Assign) and ast.unparse(n.targets[0])==key]
 return v
def one(tree,name):
 [f]=[n for n in ast.walk(tree) if isinstance(n,ast.FunctionDef) and n.name==name]
 return f
def calls(tree,name):
 return [n for n in ast.walk(tree) if isinstance(n,ast.Call) and ast.unparse(n.func)==name]
def argument(call,position,key):
 if len(call.args)>position:return call.args[position]
 [v]=[p.value for p in call.keywords if p.arg==key]
 return v
def declaration(tree,group,k,constants):
 entries=[assigned(tree,n.id) if isinstance(n,ast.Name) else n for n in assigned(tree,group).elts]
 [call]=[n for n in entries if isinstance(n,ast.Call) and n.args and ast.literal_eval(n.args[0])==k]
 fn=one(tree,call.func.id)
 label_arg=fn.args.args[6].arg
 assert label_arg in ['label','observation_label'] and fn.args.vararg.arg=='locators'
 label=ast.literal_eval(call.args[6])
 locators=[ast.literal_eval(x) for x in call.args[len(fn.args.args):]]
 assert len(locators)==2
 [spec]=calls(fn,'EmpiricalPhysicsSpec')
 assert ast.unparse(argument(spec,13,'expected_observation_label'))==label_arg
 targets=argument(spec,14,'target_rows')
 if ast.unparse(targets)=='targets(slug.lower(), label, *locators)':
  helper=one(tree,'targets')
  assert [x.arg for x in helper.args.args]==['prefix','label'] and helper.args.vararg.arg=='locators'
  targets=next(n.value for n in helper.body if isinstance(n,ast.Return))
 elif ast.unparse(targets)=='rows':targets=assigned(fn,'rows')
 [row]=calls(targets,'ExternalTargetRow')
 assert ast.unparse(row.args[3])==label_arg and ast.unparse(row.args[2])=='locator'
 [iteration]=[g for g in ast.walk(targets) if isinstance(g,ast.comprehension)]
 assert ast.unparse(iteration.iter)=='enumerate(locators, 1)' and not iteration.ifs
 counter,locator=iteration.target.elts
 assert locator.id=='locator'
 assert ast.unparse(row.args[0]) in ["f'{"+x+"}-{"+counter.id+"}'" for x in ('prefix','slug.lower()')]
 prefix=re.fullmatch(r"claim_id.removeprefix\('([^']+)'\).removesuffix\('-001'\)",ast.unparse(assigned(fn,'slug')))[1]
 slug=k.removeprefix(prefix).removesuffix('-001').lower()
 if len(fn.args.args)==9:
  key=ast.literal_eval(call.args[8]);sources=assigned(tree,'SOURCES')
  [source]=[v for n,v in zip(sources.keys,sources.values) if ast.literal_eval(n)==key]
  sid,path,h=[ast.literal_eval(assigned(constants,x.id) if isinstance(x,ast.Name) else x) for x in source.elts]
  triple=ast.Tuple(elts=[row.args[1],argument(spec,15,'source_snapshot_path'),argument(spec,16,'source_snapshot_hash')],ctx=ast.Load())
  assert ast.unparse(assigned(fn,ast.unparse(triple)))=='SOURCES[source_key]'
 else:
  sid,path,h=[ast.literal_eval(assigned(tree,x.id)) for x in [row.args[1],argument(spec,15,'source_snapshot_path'),argument(spec,16,'source_snapshot_hash')]]
 comparisons=[dict(target_id=f'{slug}-{i}',source_id=sid,source_locator=loc,predicted=label,observed=label,passed=True) for i,loc in enumerate(locators,1)]
 return dict(declaration_line=call.lineno,prediction_line=argument(spec,13,'expected_observation_label').lineno,
             observation_line=row.lineno,snapshot=path,snapshot_hash=h,comparisons=comparisons)
def bind(data,decl,expected):
 comparisons=decl['comparisons'];label=comparisons[0]['predicted']
 assert label!='changed-external-observation'
 control=dict(target_id='deliberately-tampered-unfavorable-control',predicted=label,observed='changed-external-observation',passed=True)
 iso=data['isolation_certificate'];custody=data['target_custody_certificate']
 assert iso['prediction_seal_hash']==custody['prediction_seal_hash']
 payload=dict(experiment_registration_hash=data['experiment_registration_hash'],derivation_seal_hash=data['validated_seal_hash'],
              prediction_seal_hash=iso['prediction_seal_hash'],source_snapshot_hash=decl['snapshot_hash'],
              comparisons=comparisons,tampered_control=control,complete_trace_hash=iso['trace_hash'])
 assert identity(payload)==data['measurement_receipt_hash']==expected
 assert data['passed'] is True and data['data_source_ids']==list(dict.fromkeys(c['source_id'] for c in comparisons))
 lines=[r['target_id']+': predicted '+label+'; observed '+label+'; exact match True' for r in comparisons]
 assert data['measurements']==lines+['deliberately tampered unfavorable control rejected']
 return expected
def build(raw,versions,rows):
 if not __debug__:raise RuntimeError('Assertions required')
 @functools.lru_cache(None)
 def tree(p):return ast.parse(raw(p))
 @functools.lru_cache(None)
 def sha(p):return digest(raw(p))
 source=tree(common);text=ast.unparse(source)
 for term in ["'arguments': ['physical-observation', spec.expected_observation_label]","'arguments': ['prediction']",
              "HeldLabel('external-observation', row.observed_label)",'prediction.label == release.targets[row.target_id].label',
              "prediction.label != 'changed-external-observation'",'hash_file(snapshot_path) != self.spec.source_snapshot_hash']:
  assert term in text,term
 fields=[n.target.id for n in next(n for n in source.body if isinstance(n,ast.ClassDef) and n.name=='EmpiricalPhysicsSpec').body if isinstance(n,ast.AnnAssign)]
 assert fields[13:17]==['expected_observation_label','target_rows','source_snapshot_path','source_snapshot_hash']
 archive=raw(versions['archive']);assert digest(archive)==versions['archive_sha256']
 detail=[];groups=collections.Counter()
 with zipfile.ZipFile(io.BytesIO(archive)) as old:
  for record in rows:
   k=record['claim_id'];flag=record['unfavorable_or_scope_boundary_retained']
   v=versions['claims'][k];lines=[m for m in v.get('measurements',[]) if 'exact match' in m]
   groups[flag,'all']+=1;groups[flag,'empirical']+=int(record['empirical'])
   if not lines:continue
   groups[flag,'format']+=1;groups[flag,'lines']+=len(lines)
   base='claims/'+k+'/'
   cert=json.loads(raw(record['certificate_path']))
   wrapper=cert.get('execution_file') or base+'execution.py'
   t=tree(wrapper)
   direct=[n for n in calls(t,'ClaimExecution') if any(x.arg=='empirical_validator' and ast.unparse(x.value)=='BlindExternalMeasurementValidator(root, spec)' for x in n.keywords)]
   item=dict(id=k,flagged=flag,wrapper=wrapper,printed_lines=len(lines),shared_declaration_checked=bool(direct))
   detail.append(item)
   if not direct:continue
   assert len(direct)==1
   fn=one(t,'build_execution')
   group=re.fullmatch(r"next\(\(item for item in (\w+) if item.claim_id == '([^']+)'\)\)",ast.unparse(assigned(fn,'spec')))
   assert group[2]==k
   imports={a.asname or a.name:n.module.replace('.','/')+'.py' for n in t.body if isinstance(n,ast.ImportFrom) for a in n.names}
   assert imports['BlindExternalMeasurementValidator']==common
   module=imports[group[1]]
   paths=[]
   for expr in assigned(fn,'source_files').elts:
    assert isinstance(expr,ast.BinOp) and isinstance(expr.op,ast.Div) and ast.unparse(expr.left)=='root'
    paths.append(ast.literal_eval(expr.right))
   assert {module,common,wrapper}<=set(paths) and len(set(paths))==len(paths)
   manifest=identity([dict(path=p,content_hash=sha(p)) for p in sorted(paths)])
   refreshed=json.loads(raw(v['registry_certificate']))
   assert manifest==refreshed['source_manifest_hash']
   decl=declaration(tree(module),group[1],k,tree(measured))
   assert sha(decl['snapshot'])==decl['snapshot_hash']
   path=base+'empirical_validation.json'
   frozen,current=json.loads(old.read(path)),json.loads(raw(path))
   assert frozen['validated_seal_hash']==cert['derivation_seal_hash']
   assert current['validated_seal_hash']==refreshed['derivation_seal_hash']
   item.update(scope="Both comparisons reuse the declared prediction label. Independent support requires separate source analysis.",seals=[x["validated_seal_hash"] for x in (frozen,current)],traces=[x["isolation_certificate"]["trace_hash"] for x in (frozen,current)],module=module,manifest=manifest,frozen_manifest=cert['source_manifest_hash'],
               frozen_receipt=bind(frozen,decl,cert['measurement_receipt_hash']),current_receipt=bind(current,decl,refreshed['measurement_receipt_hash']),**decl)
   groups[flag,'shared']+=1;groups[flag,'shared_lines']+=len(lines)
 return dict(groups=[dict(flagged=f,**{key:groups[f,key] for key in ['all','empirical','format','lines','shared','shared_lines']}) for f in [False,True]],rows=sorted(detail,key=lambda x:x["id"]))

root=here.parents[1]
def read(name):return json.loads((here/name).read_text())
def evidence():
 for name in ['label_sources.py','label-lean.json','label-evidence.json']:yield here/name
 for m in read('label-lean.json').values():yield root/m['log']
def report(m):return "'"+m['namespace']+".completeTargetLabels' does not depend on any axioms"
def q(s):return json.dumps(s,ensure_ascii=False)
def check_module(k,x,m,s,log):
 assert report(m)==log.splitlines()[m['line']-1]
 pairs=x['comparisons'];label=pairs[0]['predicted']
 rows=','.join('⟨'+','.join(q(c[t]) for t in ['target_id','source_id','source_locator','observed'])+'⟩' for c in pairs)
 for line in ['namespace '+m['namespace'],'def claimId : String := '+q(k),'def expectedLabel : String := '+q(label),
              'def program := ObservationPrediction.predictionProgram experimentId expectedLabel',
              'def targetRows : List TargetRow := ['+rows+']',
              'theorem completeTargetLabels : targetRows.map ObservationCarrier.ExternalTargetRow.observedLabel = [expectedLabel,expectedLabel] := rfl']:
  assert line in s.splitlines(),(k,line[:70])
 assert 'def targets : List (String × Value) := targetRows.map fun row =>\n (row.targetId,labelValue "external-observation" row.observedLabel)' in s
body="""
open SFT.Physics SFT.Host.Canonical
private def predict (p : CapabilityAdmission.Program) (seal : String) : Except String (String × String) := do
 let e ← CapabilityExecution.execute p (← ObservationValidation.inputValues seal)
 return (← ObservationValidation.observation e.output, e.traceHash)

private def testLabels (id expected : String) (p : CapabilityAdmission.Program)
    (rows : List ObservationCarrier.ExternalTargetRow) (targets : List (String × Value))
    (saved : List (String × String)) : Except String Unit := do
 for (seal, trace) in saved do
   if (← predict p seal) != (expected,trace) then throw "stored prediction or trace differs"
 if (← predict p "independent-premise-probe").1 != expected then throw "premise probe"
 let [a,b] := targets | throw "target count"
 let other := "synthetic-substitution"
 if other == expected then throw "control collision"
 let replaceLabel := fun key => (key, ObservationExperiment.labelValue "external-observation" other)
 let x := replaceLabel a.1
 let y := replaceLabel b.1
 let alternate ← predict (ObservationPrediction.predictionProgram id other) "independent-premise-probe"
 if alternate.1 != other then throw "substitution prediction"
 for (prediction, released, flags) in [(expected,targets,[true,true]),(expected,[x,b],[false,true]),
     (expected,[a,y],[true,false]),(alternate.1,[x,y],[true,true])] do
   let resultRows ← ObservationComparison.compareRows prediction released rows
   if resultRows.map (·.passed) != flags then throw "row result"
   if ObservationComparison.accepted prediction resultRows != flags.all idBool then throw "acceptance"
 match ObservationComparison.compareRows expected [a] rows with
 | .error _ => pure ()
 | .ok _ => throw "missing target accepted"

private def emitResult (k : String) (test : Except String Unit) : IO Unit := do
 match test with
 | .error e => throw (IO.userError (k ++ " " ++ e))
 | .ok _ => IO.println k

set_option maxRecDepth 8000
def main : IO Unit := do
""".replace('flags.all idBool','flags.all (fun f => f)')
def drivers(data,mapping):
 items={x['id']:x for x in data['rows'] if x['shared_declaration_checked']}
 assert items.keys()==mapping.keys() and len(items)==123
 imports=''.join('import '+m['module'][:-5].replace('/','.')+'\n' for m in mapping.values())
 audit=imports;run=imports+'import SFT.Physics.ObservationValidation\n'+body
 for k,m in mapping.items():
  ns=m['namespace'];x=items[k]
  audit+='#print axioms '+ns+'.completeTargetLabels\n'
  saved=','.join('('+q(a)+','+q(b)+')' for a,b in zip(x['seals'],x['traces']))
  run+=' emitResult '+q(k)+' (testLabels '+' '.join(ns+'.'+n for n in ['experimentId','expectedLabel','program','targetRows','targets'])+' ['+saved+'])\n'
 return {'LabelAudit.lean':audit,'LabelReplay.lean':run}
def verify(raw,versions,rows):
 data=build(raw,versions,rows);assert data==read('label-evidence.json')
 mapping=read('label-lean.json')
 for name,s in drivers(data,mapping).items():assert (here/name).read_text()==s
 for x in data['rows']:
  if not x['shared_declaration_checked']:continue
  k=x['id'];m=mapping[k]
  assert m['registry_receipt']==versions['claims'][k]['registry_receipt']
  for key in ['module','log']:assert digest((root/m[key]).read_bytes())=='sha256:'+m[key+'_sha256']
  check_module(k,x,m,(root/m['module']).read_text(),(root/m['log']).read_text())
 print('123 shared labels, 246 measurement receipts and 123 saved Lean reports checked')
def replay(lean):
 mapping=read('label-lean.json')
 assert lean(here/'LabelAudit.lean').decode().splitlines()==list(map(report,mapping.values()))
 assert lean('--run',here/'LabelReplay.lean').decode().splitlines()==list(mapping)
