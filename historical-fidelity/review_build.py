"""Compile the focused review sources in dependency order, with verified serial checkpoints on macOS."""
from pathlib import Path as P
import argparse,hashlib,os,subprocess as sp,tempfile,json,re,sys
from contextlib import ExitStack
import recurrence_review
os.chdir(P(__file__).resolve().parents[1])
h=P('historical-fidelity')
audits=['Restored','Continuity','VacuumRecurrenceWork','VacuumRecurrenceBoundary','VacuumRecurrenceProtocol','ProtocolFields']
d=h/'return'
sys.path.insert(0,str(d.resolve()))
import parent_review,zipfile,survey_review,thermal_pair,regge_sources,cosmic_sources,common_sources,weak_sources,critical_sources,successors,reconciliation,pending
checks={h/(name+'Audit.lean'):h/('restored.log' if name=='Restored' else name+'.axioms') for name in audits}
checks.update({
 d/'RecordsAudit.lean':d/'records-axioms.log',
 d/'PhysicsAudit.lean':d/'physics-axioms.log',
 d/'Audit.lean':d/'axioms.log',
 d/'Scale.lean':d/'scale.log',
 d/'LoopAudit.lean':None,
 d/'IntervalsAudit.lean':None,
 d/'HeliumAudit.lean':None,
 d/'MemoryAudit.lean':None,
 d/'RotationAudit.lean':None,
 d/'AccessAudit.lean':None,
 d/'CKMAudit.lean':None,
 d/'ReggeAudit.lean':None,
 d/'CosmicAudit.lean':None,
})
drivers=[h/'SeamSurvey.lean',d/'CKMControls.lean',d/'CKMReadings.lean',d/'AccessPaths.lean',d/'WholeLists.lean',d/'CouplingProgram.lean',h/'RationalCheck.lean',d/'RunRecords.lean',d/'Readings.lean',d/'MarketLog.lean',d/'Residuals.lean',
         h/'ProtocolFields.lean',h/'FrontierProgram.lean']
examples=[('Circle','circle'),('Dark','dark'),('Market','market'),('Draw','draws'),
          ('Wright','wright'),('Number','numbers'),('Tape','tape'),('Relations','relations'),
          ('GateTables','gate-tables')]
drivers.extend(h/(name+'Program.lean') for name,_ in examples)
drivers.extend(h/name for name in recurrence_review.programs.values())
drivers.extend(P(os.path.relpath(p)) for p in parent_review.drivers())
drivers.extend([h/'FastHash.lean',h/'VacuumValidation.lean'])

trace=h/'decision-trace'
direction=[trace/'Direction.lean',trace/'Versions.lean',d/'WeakPair.lean',d/'CriticalPair.lean',d/'CommonPair.lean',d/'CosmicPair.lean',d/'ReggePair.lean',d/'ReggeEarlierAudit.lean',d/'ThermalPair.lean',d/'ThermalEarlierAudit.lean']
import loop_sources
direction.extend([d/'LoopComparisonAudit.lean',d/'LoopPair.lean'])
import proton_sources
direction.extend([d/'ProtonAudit.lean',d/'ProtonPair.lean'])
import majorana_sources
direction.extend([d/'MajoranaAudit.lean',d/'MajoranaPair.lean'])
import label_sources,other_sources
labels=[d/'OtherLabelAudit.lean',d/'LabelAudit.lean',d/'LabelReplay.lean']
drivers.extend(labels)
import remaining_sources
intervals=[d/'IntervalChecks.lean',d/'IntervalReplay.lean']
drivers.extend(intervals)
import measurement_sources
measurement=[d/(name+'.lean') for name in ['MeasurementAudit','MeasurementReplay','WalshReplay']]+[h/(name+'.lean') for name in ['DerivationProgram','GateProgram','ReadGenerated']]+[P(measurement_sources.driver(i)) for i in measurement_sources.families]
drivers.extend(measurement)
import host_sources
host_checks=[d/("Host"+name+".lean") for name in ["Audit","Replay","Program","Observation","Labels"]]
drivers.extend(host_checks)
import demon_sources
demon=[d/("Demon"+name+".lean") for name in ["Audit","Replay","Reset","Thermal"]]
drivers.extend(demon)
import formal_sources
formal=[d/'FormalBridge.lean',d/'FormalAudit.lean',d/'FormalReplay.lean']
drivers.extend(formal)
drivers.extend(direction)
successor_checks=[p.relative_to(P.cwd()) for p in successors.audits()]
drivers.extend(successor_checks)
receipt_checks=[h/'adverse-review/Check.lean',d/'BoundReconciliation.lean']
receipt_checks.extend([d/'GrandAudit.lean',d/'SelectionBindingAudit.lean'])
drivers.extend(receipt_checks)
supplement=d/'SupplementAudit.lean'
drivers.append(supplement)

def replay_direction(lean,tmp):
 proton_sources.replay(lean)
 majorana_sources.replay(lean)
 for source,log,args in [(direction[0],'direction.log',[]),(direction[1],'versions.log',[h/'adverse-review/chronometers.txt'])]:
  actual=lean('--run',source,*args)
  if actual!=(trace/log).read_bytes():raise ValueError('Saved output differs for '+str(source))
  print('Matched',log,flush=True)
 with zipfile.ZipFile(d/'inputs.zip') as inputs:
  loop_sources.replay(inputs.read,lean,tmp)
  thermal_pair.replay(inputs.read,lean,tmp)
  regge_sources.replay(inputs.read,lean)
  cosmic_sources.replay(inputs.read,lean,tmp)
  common_sources.replay(inputs.read,lean,tmp)
  weak_sources.replay(inputs.read,lean,tmp)
  critical_sources.replay(inputs.read,lean,tmp)

def modules(roots=None):
 seen=set()
 def dependencies(path):
  for module in re.findall(r'(?m)^\s*(?:public\s+)?import\s+(?:all\s+)?([\w.]+)',path.read_text()):
   if not module.startswith('SFT.') or module in seen:continue
   seen.add(module)
   source=P(module.replace('.','/')+'.lean')
   yield from dependencies(source)
   yield source
 for path in (roots if roots is not None else [*checks,*drivers]):
  yield from dependencies(path)

def recover_reference(tmp):
 reference=P(tmp)/'reference'
 sp.run([sys.executable,'-B',d/'census.py',reference,'--offline',(d/'inputs.zip').resolve()],check=True)
 for suffix,name in [('', 'physics.jsonl'),('.seals','seals.json'),('.versions','versions.json')]:
  if P(str(reference)+suffix).read_bytes()!=(d/name).read_bytes():raise ValueError(name)
 return reference

if __name__=='__main__':
 if not __debug__:raise SystemExit('Assertions must be enabled')
 import proof_ledger,grand_sources
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--sources-only',action='store_true',help='Verify package integrity, import closure and archived comparisons without launching Lean')
 scope=parser.add_mutually_exclusive_group()
 scope.add_argument('--measurement-only',action='store_true')
 scope.add_argument('--host-only',action='store_true')
 scope.add_argument('--demon-only',action='store_true')
 scope.add_argument('--formal-pairs-only',action='store_true')
 scope.add_argument('--intervals-only',action='store_true')
 scope.add_argument('--labels-only',action='store_true')
 scope.add_argument('--recurrence-only',action='store_true',help='Restrict compilation and replay to the three recurrence audits and their validators')
 scope.add_argument('--receipts-only',action='store_true',help='Restrict compilation to the historical record checks and the single-input reconciliation reader')
 scope.add_argument('--successors-only',action='store_true',help='Compile the six successor import sets and repeat their saved axiom checks')
 scope.add_argument('--direction-only',action='store_true',help='Restrict compilation and replay to decision controls and version comparisons')
 scope.add_argument('--survey-only',action='store_true',help='Restrict compilation and replay to the survey and its imports')
 args=parser.parse_args()
 manifest=P('REVIEW.sha256').read_bytes()
 def integrity():
  pending.check(P('REVIEW.sha256').read_bytes()==manifest,'Manifest changed')
  for line in manifest.decode().splitlines():
   sha,path=line.split('  ',1)
   pending.check(pending.digest(P(path))==sha,path)
 integrity()
 with tempfile.TemporaryDirectory() as tmp,ExitStack() as stack:
  grand_sources.verify()
  with zipfile.ZipFile(d/'inputs.zip') as archive:grand_sources.verify_original(archive.read)
  ledger=proof_ledger.verify(sys.modules[__name__])
  import coupling_evidence
  coupling_evidence.verify()
  import access_evidence
  access_evidence.verify()
  survey_review.verify(P(tmp),write=not (args.measurement_only or args.host_only or args.demon_only or args.formal_pairs_only or args.intervals_only or args.labels_only or args.sources_only or args.recurrence_only or args.direction_only or args.successors_only or args.receipts_only))
  mapped=pending.verify()
  for group in mapped['groups']:
   audit=P(group['audit'])
   if audit not in checks or list(pending.closure(audit.resolve()))!=[p.resolve() for p in modules([audit])]:
    raise ValueError('Proof import graph differs for '+str(audit))
  reference=recover_reference(tmp)
  recurrence_audits=[p for p in checks if p.name.startswith('VacuumRecurrence')]
  roots=None
  if args.recurrence_only:
   assert len(recurrence_audits)==3
   roots=recurrence_audits+[h/name for name in recurrence_review.programs.values()]+[h/'FastHash.lean',h/'VacuumValidation.lean']
  if args.measurement_only:roots=measurement
  if args.host_only:roots=host_checks
  if args.demon_only:roots=demon
  if args.formal_pairs_only:roots=formal
  if args.intervals_only:roots=intervals
  if args.labels_only:roots=labels
  if args.survey_only:roots=[h/'SeamSurvey.lean']
  if args.direction_only:roots=direction
  if args.successors_only:roots=successor_checks
  if args.receipts_only:roots=receipt_checks
  sources=list(modules(roots))
  print(len(sources),'source modules located. All 347 records and receipt comparisons reproduced.',flush=True)
  if args.sources_only:
   recurrence_review.verify()
   sys.exit(0)
  env=dict(os.environ,LEAN_PATH=tmp,LEAN_NUM_THREADS='1')
  cached=os.uname().sysname=='Darwin' and not os.environ.get('SFT_REVIEW_GUARD')
  if cached:process,finish,binary=stack.enter_context(pending.session(tmp,ledger['toolchain']))
  queries={g['audit']:[x['name'] for x in g['declarations']] for g in ledger['groups']}
  visited=set()
  def completed():
   if roots is None:proof_ledger.require_queries(ledger,visited)
   else:pending.check({str(x) for x in roots if str(x) in queries}<=visited,'Scoped queries missing')
   integrity()
   if cached:finish('portable review',dict(options=vars(args),manifest=hashlib.sha256(manifest).hexdigest(),visited=sorted(visited)))
  def lean(*args,cwd=None):
   path=P(os.path.abspath(P(cwd or '.')/args[0])) if len(args)==1 else None
   key=os.path.relpath(path) if path else None
   names=queries.get(key)
   if cached and names:out=process(path,names)
   elif cached:
    with tempfile.TemporaryFile() as log:
     status=pending.slot.main(list(args),cwd=cwd,env=env,expected_binary=binary,stdout=log)
     log.seek(0);out=log.read()
     if status:raise SystemExit('Lean stopped '+str(status)+' '+out.decode(errors='replace'))
   else:
    guard=os.environ.get('SFT_REVIEW_GUARD')
    cmd=[sys.executable,P(guard).resolve(),*args] if guard else ['lean','-j1','-M32768',*args]
    result=sp.run(cmd,env=env,stdout=sp.PIPE,cwd=cwd)
    if result.returncode:print(result.stdout.decode(errors='replace'),flush=True)
    result.check_returncode()
    out=result.stdout
   if names:
    pending.check(out.decode().splitlines()==pending.expected(dict(names=names)),'Unexpected named reports '+key)
    visited.add(key)
   return out
  for p in sources:
   obj=P(tmp)/p.with_suffix('.olean')
   obj.parent.mkdir(parents=True,exist_ok=True)
   if cached:process(P.cwd()/p)
   else:lean('-o',obj,p)
   if p==P('SFT/Physics/HistoricalCKM.lean'):
    ckm=lean('--run',d/'CKMReadings.lean')
    print(ckm.decode(),end='',flush=True)
    controls=lean('--run',d/'CKMControls.lean')
    print(controls.decode(),end='',flush=True)
    sp.run([sys.executable,'-B',d/'selection.py','-'],input=ckm,check=True)
    sp.run([sys.executable,'-B',d/'selection.py','--controls','-'],input=controls,check=True)
  if args.recurrence_only:
   for audit in recurrence_audits:
    if lean(audit)!=checks[audit].read_bytes():raise ValueError(audit)
   recurrence_review.verify(lean,tmp)
   completed();sys.exit(0)
  if args.measurement_only or roots is None:measurement_sources.replay(lean,P(tmp))
  if args.measurement_only:completed();sys.exit(0)
  if args.host_only or roots is None:
   with zipfile.ZipFile(d/'inputs.zip') as inputs:host_sources.replay(inputs.read,lean,P(tmp))
  if args.host_only:completed();sys.exit(0)
  if args.demon_only or roots is None:
   with zipfile.ZipFile(d/'inputs.zip') as inputs:demon_sources.replay(inputs.read,lean)
  if args.demon_only:completed();sys.exit(0)
  if args.formal_pairs_only or roots is None:
   with zipfile.ZipFile(d/'inputs.zip') as inputs:formal_sources.replay(inputs.read,lean,P(tmp))
  if args.formal_pairs_only:completed();sys.exit(0)
  if args.intervals_only or roots is None:
   with zipfile.ZipFile(d/'inputs.zip') as inputs:remaining_sources.replay(inputs.read,lean,P(tmp))
  if args.intervals_only:completed();sys.exit(0)
  if args.labels_only or roots is None:
   label_sources.replay(lean)
   other_sources.replay(lean)
  if args.labels_only:completed();sys.exit(0)
  if args.receipts_only or roots is None:
   lean(d/'GrandAudit.lean')
   lean(d/'SelectionBindingAudit.lean')
   with zipfile.ZipFile(d/'inputs.zip') as inputs:reconciliation.replay(inputs.read,lean,P(tmp))
  if args.receipts_only:completed();sys.exit(0)
  if not (args.survey_only or args.direction_only):successors.replay(lean)
  if args.successors_only:completed();sys.exit(0)
  if not args.survey_only:replay_direction(lean,P(tmp))
  if args.direction_only:completed();sys.exit(0)
  survey_review.replay(lean,P(tmp))
  if args.survey_only:completed();sys.exit(0)
  assert P('SFT/Physics/HistoricalCKM.lean') in sources
  declarations=set()
  for src,log in checks.items():
   names=[s.split()[-1] for s in src.read_text().splitlines() if s.startswith('#print axioms ')]
   expected=["'"+name+"' does not depend on any axioms" for name in names]
   result=lean(src)
   if not names or result.decode().splitlines()!=expected:raise ValueError(src)
   if log and result!=log.read_bytes():raise ValueError(log)
   declarations.update(names)
   print(src,len(names),'clean declarations',flush=True)
  print(len(declarations),'distinct declarations with empty axiom dependencies')
  expected=b''.join(line for line in (h/'temporal.log').read_bytes().splitlines(True) if not line.startswith(b"'"))
  if lean('--run',d/'CouplingProgram.lean')!=expected:raise ValueError('temporal replay')
  if lean('--run',h/'RationalCheck.lean')!=(h/'rational.log').read_bytes():raise ValueError('rational replay')
  coupling_evidence.check_lists(lean('--run',d/'WholeLists.lean'))
  paths=lean('--run',d/'AccessPaths.lean')
  access_evidence.check_paths(paths)
  print(paths.decode(),end='')
  with zipfile.ZipFile(d/'inputs.zip') as inputs:
   def raw(path,expected=None):
    data=inputs.read(path)
    if expected is not None and 'sha256:'+hashlib.sha256(data).hexdigest()!=expected:raise ValueError(path)
    return data
   replayed=parent_review.verify(raw,lean)
   print(json.dumps(dict(parent_replay=replayed),sort_keys=True),flush=True)
  recurrence_review.verify(lean,tmp)
  if json.loads(lean('--run',d/'RunRecords.lean','3'))!=json.loads((d/'cycle.json').read_text()):raise ValueError('recurrence records')
  if lean('--run',d/'Readings.lean',reference,d/'physics.jsonl')!=(d/'readings.log').read_bytes():raise ValueError('integrated comparisons')
  for name,arg,log in [('MarketLog',h/'return/market.csv','market'),('Residuals',h/'adverse-review/chronometers.txt','residuals')]:
   if lean('--run',h/'return'/(name+'.lean'),arg)!=(h/'return'/(log+'.log')).read_bytes():raise ValueError(name)
  for name,log in examples:
   if lean('--run',h/(name+'Program.lean'))!=(h/(log+'.log')).read_bytes():raise ValueError(name)
  lean('--run',h/'FrontierProgram.lean')
  if json.loads(lean('--run',h/'ProtocolFields.lean'))!=json.loads((h/'vocabulary.json').read_text())[-1]['protocol']:raise ValueError('protocol')
  lean(supplement)
  completed()
  print('Full review passed')
