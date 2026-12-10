"""Compare the two formal flags with their separate observations and saved evidence."""
import ast,hashlib,html,json,re
from fractions import Fraction as F
from pathlib import Path
import label_sources as L,remaining_sources as R,selection
from versions import digest
here=L.here
root=L.root
mapping=L.read('formal-map.json')
snap=Path('publication/emergency/riemann-comparison/original-snapshots')
early={'SFT-v1':['sftoe/core.py','sftoe/proof.py'],'SFT-v2':['pure/MASTER.md']}
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
def load(p):return json.loads((root/p).read_bytes())
def evidence():
 for name in ['formal_sources.py','formal-map.json','formal-evidence.json','formal-cases.json']:yield here/name
 for repo,files in early.items():
  yield here.parent/'lineage'/(repo+'-audit.json')
  for p in files:yield root/snap/repo/p
 for x in L.read('formal-evidence.json')['entries'].values():
  for p in x['local']:yield root/p
def previous():
 out={}
 for repo,files in early.items():
  meta=json.loads((here.parent/'lineage'/(repo+'-audit.json')).read_bytes())
  for p in files:
   data=(root/snap/repo/p).read_bytes()
   oid=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
   assert oid==meta['blobs'][p]
   out[p]=dict(repo=repo,commit=meta['commit'],blob=oid)
 return out
def binding(raw,row,m,*,reconstructed=None,distinct_result=False):
 k=row['claim_id'];cert=json.loads(raw(row['certificate_path']))
 w=cert.get('execution_file') or 'claims/'+k+'/execution.py'
 t=ast.parse(raw(w));[call]=[x.value for x in ast.walk(L.one(t,'build_execution')) if isinstance(x,ast.Return)]
 p,name=R.imports(t)[call.func.id];tree=ast.parse(raw(p));fn=L.one(tree,name)
 [c]=L.calls(fn,'ClaimExecution')
 files=[]
 for x in R.expand(fn,L.argument(c,2,'source_files')).elts:
  if ast.unparse(x)=='execution_file':files.append(w)
  else:
   assert isinstance(x,ast.BinOp) and isinstance(x.op,ast.Div) and ast.unparse(x.left)=='root'
   files.append(ast.literal_eval(x.right))
 manifest=L.identity([dict(path=a,content_hash=digest(raw(a))) for a in sorted(files)])
 assert manifest==cert['source_manifest_hash']
 law=R.imports(tree)['SPEC'][0]
 assert {w,p,law}<=set(files)
 doc=load(m['completion']);report=load(doc['program_report'])
 assert doc['status']=='complete' and doc['claim_id']==k and doc['source_commit']==report['source_commit']==pin
 assert report['source_manifest_hash']==manifest and report['status']=='PASS'
 assert report['candidate_lookup_decisions']==doc['candidate_rows']
 assert all(report[z] is True for z in ['all_census_trace_hashes_match','all_decision_proof_hashes_match','closure_and_controls_match','registration_fields_match'])
 static=report['static_registration_statement'];executed=report['executed_registration_statement']
 assert static==json.loads(raw('claims/'+k+'/registration.json'))['statement']
 if distinct_result:
  assert static!=row['exact_result']==cert['exact_result']
 else:assert static==row['exact_result']
 assert executed==row['registered_statement'] and static!=executed
 terms=selection.hits(executed+' '+row['exact_result'])
 assert bool(terms)==row['unfavorable_or_scope_boundary_retained']
 def hits(a,b):return selection.hits(a+' '+b)
 def change(x):return x.replace('Magnetic tension','Magnetic stress').replace('mismatch','difference')
 screens=dict(original=terms,static_in_both=hits(static,static),change_executed_only=hits(change(executed),static),change_result_only=hits(executed,change(static)),change_both=hits(change(executed),change(static)))
 assert not screens['change_both']
 names=doc['audited_declarations'];lines=(root/m['log']).read_text().splitlines()
 assert not doc['axiom_dependencies'] and len(lines)==len(set(names))==len(names)
 assert set(lines)=={"'"+n+"' does not depend on any axioms" for n in names}
 local={p:digest((root/p).read_bytes()) for p in [m['completion'],m['log'],doc['program_report']]}
 for n,h in doc['lean_source_sha256'].items():
  path='SFT/Physics/'+n+'.lean';local[path]=digest((root/path).read_bytes());assert local[path]=='sha256:'+h
 output=doc['program_report'].replace('_report.json','_output.json')
 if reconstructed is not None:output=None
 for file in [output,m['driver']]:
  if file:local[file]=digest((root/file).read_bytes())
 saved=load(output) if output else dict(reconstructed)
 assert saved.pop('unknown_id')=='StopIteration'
 reg=saved['registration']
 assert reg['claim_id']==k and reg['source_hash']==manifest and reg['statement']==executed
 assert reg['evidence_mode']==('empirical' if row['empirical'] else 'formal')
 def original(name):return json.loads(raw('claims/'+k+'/'+name+'.json'))
 assert L.identity(dict(claim_id=k,**saved['census']))==L.identity(original('candidate_census'))
 assert L.identity(dict(claim_id=k,closure=saved['closure'],decisions=saved['decisions']))==L.identity(original('elimination_receipt'))
 assert L.identity(dict(claim_id=k,controls=saved['controls']))==L.identity(original('controls'))
 ids=[c['candidate_id'] for c in saved['census']['candidates']]
 assert len(set(ids))==len(ids)==doc['candidate_rows']==saved['census']['expected_cardinality']
 assert ids==[z['candidate_id'] for z in saved['decisions']]
 [winner]=[z['candidate_id'] for z in saved['decisions'] if z['survives'] is True]
 assert len(saved['controls'])==4 and all(z['passed'] is True for z in saved['controls'])
 receipt=json.loads(raw(row['receipt_path']))
 payload=dict(engine_id=receipt['engine_id'],**saved)
 seal=L.identity(payload)
 assert seal==receipt['derivation_seal_hash']==cert['derivation_seal_hash']
 alternate=L.identity(dict(payload,registration=dict(reg,statement=static)))
 assert alternate!=seal
 # Hold IDs, form, closure and all unmodified fields fixed for each corruption.
 def replace_first(key,field,value):
  return [dict(saved[key][0],**{field:value})]+saved[key][1:]
 changed=[dict(decisions=replace_first('decisions','survives',not saved['decisions'][0]['survives'])),
          dict(decisions=replace_first('decisions','proof_hash','changed')),
          dict(controls=replace_first('controls','passed',False)),
          dict(census=dict(saved['census'],candidates=list(reversed(saved['census']['candidates']))))]
 assert all(L.identity(dict(payload,**delta))!=seal for delta in changed)
 return dict(wrapper=w,execution=p,law=law,manifest=manifest,local=local,screen=screens,program=doc['program_report'],output=output,
             winner=winner,seal=seal,substituted_wording_seal=alternate,candidates=doc['candidate_rows'],saved=len(names),modules=len(doc['lean_source_sha256']))
def observations(raw,k,m,versions):
 family=m['family'];stem='SFT/Physics/'+family+'Observation'
 records=(root/(stem+'Records.lean')).read_text()
 files=dict(re.findall(r'\("([^"]+)","(sha256:[^"]+)"\)',records))
 assert len(files)==(6 if family=='Collective' else 8)
 for path,h in files.items():assert digest(raw(path))==h
 path=re.search('def sourcePath : String := "(.*?)"',records)[1]
 assert path in files
 def unique(pairs):
  assert len(dict(pairs))==len(pairs)
  return dict(pairs)
 record=json.loads(raw(path),object_pairs_hook=unique)
 assert record['formal_receipt_hash']==versions['claims'][m['parent']]['registry_receipt']
 assert record['formal_receipt_hash'] in records
 assert len(record['sources'])==len(files)-1
 validation=(root/(stem+'Validation.lean')).read_text()
 begin=validation.index(' let analysis ← '+family+'Observation')
 end=validation.index('\n',validation.index(' let passed :=',begin))
 part=validation[begin:end]
 old=next(x for x in L.read('remaining-evidence.json')['rows'] if x['id']==k)
 implementation=raw(old['validator']).decode()
 result=dict(files=files,path=path,gate=part,gate_line=validation.count('\n',0,begin)+1,validator=old['validator'],source_line=old['validate_line'])
 if family=='Collective':
  assert record['historical_blindness_claimed'] is False
  a=record['registered_target']
  assert (a['alfven_observation_year_first'],a['alfven_observation_year_last'])==(2007,2014)
  assert 'target["alfven_observation_year_first"] == 2007 and target["alfven_observation_year_last"] == 2014' in implementation
  assert 'yes "alfven_record_complete"' in part
  page=next(p for p in files if p.endswith('nasa-stereo-alfven-wave-list.html'))
  phrase='from year 2007 to year 2014'
  result['boundary']=record['historical_boundary']
 else:
  moon=record['sources'][5]['rows']['lunar_synchronous_rotation']
  exact=F(moon['orbit_duration_days'])*24;rounded=F(moon['orbit_duration_hours_approximate'])
  assert exact==F(3276,5) and rounded==F(moon['rotation_duration_hours'])==655 and abs(exact-rounded)<F(1,2)
  assert '"moon_one_to_one": moon_orbit == moon_rotation' in implementation
  assert '!yes "btfr_central_contains_four" && yes "btfr_systematic_contains_four"' in part
  slope=record['sources'][3]['rows']['baryonic_tully_fisher']
  c,u=map(F,[slope['reported_central_slope'],slope['reported_central_slope_uncertainty']])
  assert c+u==F(394,100) and list(map(F,slope['reported_systematic_slope_interval']))==[F(7,2),4]
  result.update(orbit_exact_conversion=str(exact),approximate_hours=str(rounded),central_endpoints=[str(c-u),str(c+u)],boundary=record['methodological_boundary'])
  page=next(p for p in files if p.endswith('nasa-grc-moon-tidal-locking.html'))
  phrase='27.3 days (approximately 655 hours)'
 text=' '.join(html.unescape(re.sub('<[^>]*>',' ',raw(page).decode(errors='replace'))).split())
 assert phrase in text
 result.update(page=page,phrase=phrase)
 return result
def build(raw,versions,rows):
 index={r['claim_id']:r for r in rows}
 assert {k for k,r in index.items() if not r['empirical'] and r['unfavorable_or_scope_boundary_retained']}=={m['parent'] for m in mapping.values()}
 entries={}
 for k,m in mapping.items():
  r=index[k];x=binding(raw,r,m)
  if k!=m['parent']:
   assert m['parent'] in r['dependencies'] and r['empirical']
   x['observation']=observations(raw,k,m,versions)
  entries[k]=x
 return dict(previous=previous(),entries=entries)

def cases(family,record):
 import copy
 out=[]
 def add(name,expected,changes,field,value):
  item=copy.deepcopy(record)
  for path,replacement in changes:
   parent=item
   for key in path[:-1]:parent=parent[key]
   assert parent[path[-1]]!=replacement
   parent[path[-1]]=replacement
  out.append((item,dict(name=name,expected=expected,changes=[list(pair) for pair in changes],field=field,value=value)))
 if family=='Collective':
  def edits(**kw):return [(['registered_target',k],v) for k,v in kw.items()]
  add('registered',True,[],'alfven_year_count',8)
  add('shift both years',False,edits(alfven_observation_year_first=2008,alfven_observation_year_last=2015),'alfven_year_count',8)
  add('shorten span',False,edits(alfven_observation_year_last=2013),'alfven_year_count',7)
  add('change exponent',False,edits(blackbody_exponent=3),'blackbody_exponent_matches',False)
  add('just beyond one percent',False,edits(blackbody_historical_stefan_constant_relative_agreement_upper='10001/1000000'),'blackbody_coefficient_agreement',False)
  add('narrowing below twenty',False,edits(laser_unmodified_linewidth_lower_hz=9999999),'laser_feedback_narrows',False)
  add('one probe',False,edits(plasma_probe_flight_count=1),'plasma_direct_relation',False)
  add('missing coverage declaration',False,edits(all_registered_rows_retained=False),'all_rows_retained',False)
 else:
  def edit(i,key,v):
   [name]=record['sources'][i]['rows']
   return (['sources',i,'rows',name,key],v)
  orbit='orbit_duration_hours_approximate';spin='rotation_duration_hours'
  add('registered',True,[],'moon_one_to_one',True)
  add('convert displayed days first',False,[edit(5,orbit,'3276/5')],'moon_one_to_one',False)
  add('change both hour fields equally',True,[edit(5,orbit,'3276/5'),edit(5,spin,'3276/5')],'moon_one_to_one',True)
  add('change days alone',True,[edit(5,'orbit_duration_days','28/1')],'moon_one_to_one',True)
  add('change lunar rotation',False,[edit(5,spin,'654/1')],'moon_one_to_one',False)
  add('change Mercury period alone',True,[edit(6,'sidereal_rotation_period_days','60/1')],'mercury_is_three_to_two_boundary',True)
  add('erase Mercury boundary',False,[edit(6,'orbital_cycles',3)],'mercury_is_three_to_two_boundary',False)
  add('central upper endpoint reaches four',False,[edit(3,'reported_central_slope','391/100')],'btfr_central_contains_four',True)
  add('systematic upper endpoint below four',False,[edit(3,'reported_systematic_slope_interval',['7/2','399/100'])],'btfr_systematic_contains_four',False)
  old=record['sources'][1]['rows']['piecewise_main_sequence_mass_luminosity']['complete_rows']
  add('drop four stellar rows',False,[edit(1,'complete_rows',old[-2:])],'all_six_stellar_rows_retained',False)
 return out

def audit(data):
 modules=[];names=[]
 for k,x in data['entries'].items():
  modules.extend(p[:-5].replace('/','.') for p in x['local'] if p.endswith('.lean'))
  names.extend(load(mapping[k]['completion'])['audited_declarations'])
 assert len(names)==len(set(names))==634
 return ''.join('import '+m+'\n' for m in sorted(set(modules)))+''.join('#print axioms '+n+'\n' for n in names)

def driver(data):
 s="""import SFT.Physics.HistoricalFormalSources
open SFT.Physics SFT.Host.Canonical HistoricalFormalSources LeptonIntervals
open SFT.Physics.RunningConvergenceMeasurement (field sameValue)
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000
"""
 for k,x in data['entries'].items():
  if 'observation' not in x:continue
  f=mapping[k]['family'];o=x['observation']
  # Retain the entire registered analysis/controls block verbatim.
  s+='\nopen '+f+'ObservationValidation in\nprivate def gate'+f+' (target : Value) : Except String Value := do\n'+o['gate']+'\n return .object [("analysis",analysis),("formal",.boolean formal),("empirical",.boolean empirical),("passed",.boolean passed)]\n'
 s+="""
private def getResult {α : Type} (r : Except String α) : IO α := do
 match r with
 | .ok x => return x
 | .error e => throw (IO.userError e)
private def rejected {α : Type} (r : Except String α) : IO Unit := do
 match r with
 | .ok _ => throw (IO.userError "changed file accepted")
 | .error _ => pure ()
private def readFiles (dir : System.FilePath) (paths : List (String × String)) : IO Files := do
 paths.mapM fun (p,_) => do pure (p,← IO.FS.readBinFile (dir / p))
private def readRecord (path : String) : IO Value := do
 getResult (decode (← IO.FS.readBinFile path))
def main (args : List String) : IO Unit := do
 let family::dir::seal::host::impl::altered::examples := args | throw (IO.userError "missing inputs")
 let snap ← getResult (HostilePackage.snapshotFromFiles "review" (some []) (some []))
 let alternate ← readRecord altered
"""
 for f in ['Collective','Stellar']:
  fn=f.lower()
  target='(← getResult (field record "registered_target"))' if f=='Collective' else 'record'
  s+=f''' if family == "{f}" then
  let files ← readFiles (System.FilePath.mk dir) {f}ObservationRecords.sourceHashes
  let baseline ← getResult ({fn} files seal host impl snap snap)
  IO.println (render baseline.value)
  let path := {f}ObservationRecords.sourcePath
  rejected ({fn} [] seal host impl snap snap)
  rejected ({fn} ((path, (← IO.FS.readBinFile altered)) :: files) seal host impl snap snap)
  -- Exercise the historical two-input interface separately. This is a
  -- deliberately mismatched record, never a candidate for registration.
  let separate ← getResult ({f}ObservationValidation.validate files alternate {f}ObservationExperiment.claimId seal host impl snap snap)
  IO.println (render separate.value)
  for pathIn in examples do
   let record ← readRecord pathIn
   let result ← getResult (gate{f} {target})
   IO.println (render result)
  return
'''
 return s+' throw (IO.userError "unknown family")\n'
def plans(raw,data):
 return {k:[meta for _,meta in cases(mapping[k]['family'],json.loads(raw(x['observation']['path'])))] for k,x in data['entries'].items() if 'observation' in x}
def verify(raw,versions,rows):
 if not __debug__:raise RuntimeError('Assertions required')
 data=build(raw,versions,rows)
 assert data==L.read('formal-evidence.json') and plans(raw,data)==L.read('formal-cases.json')
 assert audit(data)==(here/'FormalAudit.lean').read_text()
 assert driver(data)==(here/'FormalReplay.lean').read_text()
 a,b=[x['screen'] for k,x in data['entries'].items() if k==mapping[k]['parent']]
 assert a['original']==['tension'] and not a['change_executed_only'] and a['change_result_only']==['tension']
 assert b['original']==b['change_result_only']==b['change_executed_only']==['mismatch']
 assert sum(x['candidates'] for x in data['entries'].values())==4864
 print('4864 ordered decisions, 16 controls and four derivation seals matched. Twenty changed copies differ.')
 print('Two formal flags, four manifests, 118 Lean module hashes, 634 saved reports and 14 observation files matched. Prepared 18 analysis cases.')
def replay(raw,lean,tmp):
 for file in ['FormalBridge.lean','FormalAudit.lean']:
  p=here/file;names=re.findall(r'^#print axioms (\S+)',p.read_text(),re.M)
  assert lean(p).decode().splitlines()==["'"+n+"' does not depend on any axioms" for n in names]
 for k,x in L.read('formal-evidence.json')['entries'].items():
  actual=json.loads(lean('--run',root/mapping[k]['driver'],x['manifest']))
  assert L.identity(actual)==L.identity(load(x['output'])),k
  print(k,x['candidates'],'native candidate decisions matched')
  if 'observation' not in x:continue
  o=x['observation'];family=mapping[k]['family']
  folder=tmp/family;folder.mkdir()
  for p,h in o['files'].items():
   b=raw(p);assert digest(b)==h
   path=folder/p;assert path.resolve().is_relative_to(folder.resolve())
   path.parent.mkdir(exist_ok=True,parents=True);path.write_bytes(b)
  expected=json.loads(raw('claims/'+k+'/empirical_validation.json'));assert expected.pop('claim_id')==k
  iso=expected['isolation_certificate'];paths=[]
  items=cases(family,json.loads(raw(o['path'])))
  for i,(record,_) in enumerate(items):
   path=folder/(str(i)+'.json');path.write_text(json.dumps(record,ensure_ascii=False));paths.append(path)
  outputs=[json.loads(z) for z in lean('--run',here/'FormalReplay.lean',family,folder,expected['validated_seal_hash'],iso['host_platform'],iso['python_implementation'],paths[1],*paths).splitlines()]
  baseline,separate,*runs=outputs
  assert L.identity(baseline)==L.identity(expected) and baseline['passed'] is True
  assert separate['passed'] is False and separate['measurements']==baseline['measurements']
  assert separate['measurement_receipt_hash']!=baseline['measurement_receipt_hash']
  assert len(runs)==len(items)
  for (_,case),run in zip(items,runs):
   assert run['formal'] is True and run['empirical'] is run['passed'] is case['expected'],case
   assert L.identity(run['analysis'][case['field']])==L.identity(case['value']),case
  print(family,len(items),'native analysis cases and full original receipt matched. Separate altered payload returned false with unchanged wording.')
