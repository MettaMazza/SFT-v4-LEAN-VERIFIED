"""Two separate criteria for identity. Historical files are read only as evidence."""
import ast,hashlib,json,re,host_history,math
from collections import Counter
from fractions import Fraction as Q
from formal_sources import here,root,snap,load,L,pin
from versions import digest
k='SFT-CONSC-IDENTITY-CONTINUITY-001'
base='claims/'+k+'/'
prefix='verification/TURN1409_IDENTITYCONTINUITY'
completion=prefix+'_COMPLETION.json'
folder=prefix+'/identitycontinuity1409_'
pre='experiments/sealed_predictions/consciousness_foundation_complete_pre_source.json'
audit='experiments/consciousness/source_feature_audit.json'
targets='experiments/consciousness/claim_specific_external_targets.json'
module='SFT/Consciousness/CrossHostReturn.lean'
def previous():
 meta=json.loads((here.parent/'lineage/SFT-v1-audit.json').read_bytes())
 result={}
 for p in ['secondary_investigation/reincarnation_orbit_matching.py','secondary_investigation/reincarnation_orbit_findings.md','sftoe/core.py','sftoe/discovery.py','sftoe/proof.py']:
  f=snap/'SFT-v1'/p;b=(root/f).read_bytes()
  oid=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
  assert oid==meta['blobs'][p]
  result[str(f)]=dict(commit=meta['commit'],blob=oid)
  if p.endswith('matching.py'):
   s=ast.unparse(ast.parse(b))
   assert s.count('range(10)')==2 and all(x in s for x in ['set(v1[-4:])','set(v2[-4:])','cycle1 == cycle2','run_reincarnation_test(Fraction(3, 20), Fraction(7, 40))','target = Fraction(1, 5)'])
  if p.endswith('discovery.py'):
   s=b.decode()
   assert all(x in s for x in ['allowed_preimages=(2, 3, 5)','verify_hypothesis_orbit(p)','ProofNode("hypothesis", str(p))'])
 repo='SFT-v2';p='pure/MASTER.md';f=snap/repo/p
 meta=json.loads((here.parent/'lineage/SFT-v2-audit.json').read_bytes())
 b=(root/f).read_bytes()
 oid=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
 assert oid==meta['blobs'][p]
 lines=b.decode().splitlines()
 assert 'parts_start = (orbit[0], orbit[2])' in '\n'.join(lines[5910:5944])
 assert 'fn = folded.numerator if folded != ONE else p1 * p2' in '\n'.join(lines[6084:6104])
 result[str(f)]=dict(commit=meta['commit'],blob=oid)
 return result
def grid():
 rows=[]
 for n in range(1,16):
  rank=2*n%15 or 15
  reduced=rank//math.gcd(rank,15) if rank!=15 else 15
  assert (rank%3,rank%5)==(2*n%3,2*n%5)
  rows.append([n,reduced,rank])
 assert len({(r%3,r%5) for _,_,r in rows})==15
 assert [n for n,r,g in rows if r!=g]==[3,5,6,9,10,12]
 return rows
def code(x):return 101*x.numerator+x.denominator
def trace(x):
 # Independent closed form. Clear the binary factor, then find the order
 # of 2 modulo the odd denominator, using the singleton convention for One.
 q=x.denominator;d=q;a=0
 while d%2==0:a+=1;d//=2
 period=next(i for i in range(1,d+1) if pow(2,i,d)==1%d)
 def at(i):return Q((x.numerator*pow(2,i,q))%q or q,q)
 sample=[at(i) for i in range(10)]
 cycle={at(a+i) for i in range(period)}
 assert len(cycle)==period and at(a+period)==at(a)
 return sample,tuple(sorted(set(map(code,sample[6:])))),tuple(sorted(map(code,cycle))),d
def inputs():return [Q(p,q) for q in range(1,101) for p in range(1,q+1)]
def census():
 states=sorted(set(inputs()))
 assert len(states)==3044 and len(inputs())==5050
 data={x:trace(x) for x in states}
 byWindow={};byCycle={};counts={}
 for x,(_,w,c,d) in data.items():
  assert byWindow.setdefault(w,c)==c and byCycle.setdefault(c,d)==d
 def pairs(counter):return sum(n*(n-1)//2 for n in counter.values())
 for d in [None,*range(1,100,2)]:
  xs=[(w,c) for _,w,c,t in data.values() if d is None or t==d]
  w=Counter(a for a,b in xs);c=Counter(b for a,b in xs)
  same=pairs(c);short=pairs(w);odd=pairs(Counter(byCycle[b] for a,b in xs))
  counts[str(d or 'all')]=dict(states=len(xs),cycles=len(c),pairs=len(xs)*(len(xs)-1)//2,
   same_odd=odd,shared=same,window=short,missed=same-short,false_window_matches=0,odd_only=odd-same)
 for name,truth in [('5',True),('7',False)]:assert (counts[name]['cycles']==1)==truth
 examples={}
 for x,y in [(Q(3,20),Q(7,40)),(Q(1,7),Q(3,7)),(Q(1,11),Q(2,11))]:
  a,w,c,d=data[x];b,z,e,f=data[y]
  examples[str(x)+' and '+str(y)]=dict(left=list(map(str,a)),right=list(map(str,b)),window=w==z,shared=c==e,odd=d==f)
 return dict(unit='unordered distinct reduced states from 1 <= p <= q <= 100',counts=counts,examples=examples)
def named():
 s=(root/module).read_text()
 names=['SFT.Consciousness.CrossHostReturn.'+n for n in re.findall(r'^theorem (\w+)',s,re.M)]
 names+=['SFT.Consciousness.CrossHostLabels.'+n for n in re.findall(r'^theorem (\w+)',(root/'SFT/Consciousness/CrossHostLabels.lean').read_text(),re.M)]
 return names+load(completion)['audited_declarations']
def queries():
 return 'import SFT.Consciousness.CrossHostLabels\nimport SFT.Consciousness.CrossHostReturn\nimport SFT.Consciousness.IdentityContinuityValidation\n'+''.join('#print axioms '+n+'\n' for n in named())
def build(raw):
 files={}
 def read(p):
  b=raw(p);files[p]=digest(b);return b
 def obj(p):return json.loads(read(p))
 c=obj(base+'certificate.json');receipt=obj(c['engine_receipt_path'])
 assert receipt['claim_id']==k and receipt['model_admitted'] and receipt['receipt_hash']==c['engine_receipt_hash']
 w=c.get('execution_file') or base+'execution.py'
 t=L.one(ast.parse(read(w)),'build_execution')
 [seq]=[n.value for n in ast.walk(t) if isinstance(n,ast.Assign) and ast.unparse(n.targets[0])=='source_files']
 paths=[]
 for v in seq.elts:
  assert isinstance(v.op,ast.Div) and ast.unparse(v.left)=='root'
  paths.append(ast.literal_eval(v.right))
 manifest=L.identity([dict(path=p,content_hash=digest(read(p))) for p in sorted(paths)])
 assert w in paths and manifest==c['source_manifest_hash']
 for p,phrase in [('obligations','row("IDENTITY-CONTINUITY"'),('generated_law','FAMILY_ORDER[5]: exact["complementary_pair_recurs"]'),('structural_model','"complementary_pair_recurs": fold(pair[0]) == pair[1]'),('empirical_program','row["observed_label"] != row["expected_label"]')]:
  path='sft/consciousness_cognitive_science/'+p+'.py'
  assert path in paths and phrase in read(path).decode()
 read(base+'independent_validator.py')
 doc=load(completion)
 assert doc['status']=='complete' and doc['source_commit']==pin and doc['claim_id']==k and not doc['axiom_dependencies']
 local={p:digest((root/p).read_bytes()) for p in [completion,*doc['lean_source_sha256'],*[folder+n+'.json' for n in ['program_output','empirical_output','full_entry_audit_report','independent_report','program_report','empirical_report']]]}
 for p,h in doc['lean_source_sha256'].items():assert local[p]=='sha256:'+h
 report=load(folder+'full_entry_audit_report.json')
 assert report['declarations']==doc['audited_declarations'] and len(set(report['declarations']))==report['count']==137
 cases=load(folder+'independent_report.json')
 assert [(z['case'],z['result']['passed']) for z in cases]==[('original',True),('omitted_candidate',False),('additional_survivor',False),('failed_control',False)]
 program=load(folder+'program_output.json')
 assert program.pop('unknown_id')=='StopIteration'
 assert program['registration']['source_hash']==manifest
 for p,fields in [('candidate_census',program['census']),('elimination_receipt',{a:program[a] for a in ['decisions','closure']}),('controls',dict(controls=program['controls']))]:
  assert L.identity(dict(claim_id=k,**fields))==L.identity(obj(base+p+'.json'))
 assert [x['candidate_id'] for x in program['decisions']]==[x['candidate_id'] for x in program['census']['candidates']]
 assert len(program['decisions'])==256 and sum(x['survives'] for x in program['decisions'])==1
 assert len(program['controls'])==4 and all(x['passed'] for x in program['controls'])
 seal=L.identity(dict(engine_id=receipt['engine_id'],**program))
 assert seal==c['derivation_seal_hash']==receipt['derivation_seal_hash']
 s,a,t=map(obj,[pre,audit,targets])
 for x,key in [(s,'complete_branch_pre_source_seal_hash'),(a,'audit_hash'),(t,'targets_hash')]:
  assert L.identity({n:v for n,v in x.items() if n!=key})==x[key]
 assert t['source_feature_audit_file_hash']==files[audit] and t['source_feature_audit_hash']==a['audit_hash']
 snapshots={**s['sealed_files'],**a['manifest_hashes']}
 for source in a['sources']:
  for z in source['transport_history']:
   p=z.get('snapshot_path');h=z.get('snapshot_hash')
   if p and h:assert snapshots.setdefault(p,h)==h
 for p,h in snapshots.items():assert digest(read(p))==h
 [row]=[x for x in t['targets'] if x['claim_id']==k]
 assert row['expected_label']==row['observed_label'] and row['exact_match']
 selected=[x for x in a['sources'] if x['source_id'] in c['external_data_source_ids']]
 assert len(selected)==2 and all(not x['missing_registered_features'] for x in selected)
 builder=read('tools/build_consciousness_external_targets.py').decode()
 assert 'observed_label = binding.expected_label if consequence_reconstructed else "unresolved-at-registered-external-boundary"' in builder
 assert 'literal = feature.casefold() in corpus' in read('tools/audit_consciousness_source_features.py').decode()
 hits={}
 for x in selected:
  [path]=x['usable_snapshot_paths']
  text=read(path).decode(errors='ignore').casefold()
  hits[path]={f['feature']:text.count(f['feature'].casefold()) for f in x['registered_features']}
  assert len(hits[path])==5 and all(hits[path].values())
 lookup={x['source_id']:x for x in a['sources']}
 assert len(t['targets'])==len({r['claim_id'] for r in t['targets']})==72
 for r in t['targets']:
  ev=r['source_evidence']
  for z in ev:
   src=lookup[z['source_id']]
   assert z['present_feature_count']==sum(f['present'] for f in src['registered_features'])
   assert z['registered_feature_count']==len(src['registered_features'])
   assert z['complete_registered_feature_set']==src['all_registered_features_present']
   for key in ['usable_snapshot_count','missing_registered_features','adverse_or_boundary_role','evidence_class']:assert z[key]==src[key]
   assert z['usable_snapshot_count']>=1 and z['present_feature_count']>=1 and isinstance(z['missing_registered_features'],list)
  assert sum(z['complete_registered_feature_set'] for z in ev)>=r['evaluation']['minimum_complete_source_count']
  assert r['observed_label']==r['expected_label'] and r['exact_match']
 official=obj(base+'empirical_validation.json');saved=load(folder+'empirical_output.json')
 assert official['validated_seal_hash']==seal and official['measurement_receipt_hash']==c['measurement_receipt_hash']
 assert saved['validated_seal_hash']=='native-identitycontinuity1409'
 assert saved['measurements']==official['measurements'] and len(saved['measurements'])==5 and saved['passed'] and official['passed']
 assert L.identity({n:v for n,v in receipt.items() if n!='receipt_hash'})==receipt['receipt_hash']
 assert L.identity({n:v for n,v in official.items() if n!='claim_id'})==receipt['empirical_validation_hash']==c['empirical_validation_hash']
 assert {n for n in saved if saved[n]!=official[n]}=={'validated_seal_hash','measurement_receipt_hash','isolation_certificate','target_custody_certificate'}
 label=row['expected_label']
 for result in [official,saved]:
  iso=result['isolation_certificate']
  for record in [iso,result['target_custody_certificate']]:
   assert L.identity({n:v for n,v in record.items() if n!='certificate_hash'})==record['certificate_hash']
  payload=dict(experiment_registration_hash=result['experiment_registration_hash'],derivation_seal_hash=result['validated_seal_hash'],
    prediction_seal_hash=iso['prediction_seal_hash'],external_extraction_hash=L.identity([a['audit_hash'],t['targets_hash'],row]),
    comparison=dict(target_id=row['target_id'],predicted=label,observed=row['observed_label'],passed=True,directness=row['directness'],empirical_disposition=row['empirical_disposition']),
    tampered_control=dict(predicted=label,observed=label+'__tampered',passed=True),
    missing_feature_control=dict(source_id='CONSC-SYNESTHETIC-COLOUR-MATCH-2008',missing_features_remain_absent=True,missing_features_used_as_support=False),
    complete_trace_hash=iso['trace_hash'])
  assert L.identity(payload)==result['measurement_receipt_hash']
  for field in ['derivation_seal_hash','external_extraction_hash','prediction_seal_hash','complete_trace_hash']:
   assert L.identity(dict(payload,**{field:'changed'}))!=result['measurement_receipt_hash']
 return dict(history=host_history.verify(),grid=grid(),literal_hits=hits,previous=previous(),census=census(),manifest=manifest,seal=seal,receipt=c['engine_receipt_path'],local=local,files=files,
  replay_files=sorted(set(snapshots)|{pre,audit,targets}),target=row,features={x['source_id']:[y['feature'] for y in x['registered_features']] for x in selected},
  same_label=sum(x['expected_label']==row['expected_label'] for x in t['targets']),messages=official['measurements'])
def evidence():
 yield here/'host_history.py'
 yield host_history.archive
 yield here/'host_sources.py'
 yield here/'host-evidence.json'
 x=L.read('host-evidence.json')
 for p in [*x['previous'],*x['local']]:yield root/p
def verify(raw):
 assert build(raw)==L.read('host-evidence.json')
 assert queries()==(here/'HostAudit.lean').read_text()
 print('Cross-host sources, 256 ordered decisions, four controls and both receipt identities checked. Pair counts are arithmetic references pending Lean.')
def replay(raw,lean,tmp):
 data=L.read('host-evidence.json')
 assert lean(here/'HostAudit.lean').decode().splitlines()==["'"+n+"' does not depend on any axioms" for n in named()]
 lines=lean('--run',here/'HostReplay.lean').decode().splitlines()
 assert lines[:15]==["grid "+" ".join(map(str,r)) for r in grid()]
 lines=lines[15:]
 assert len(lines)==5050
 for x,line in zip(inputs(),lines):
  sample,w,c,_=trace(x)
  assert line==' '.join(','.join(map(str,v)) for v in [map(code,sample),w,c]),x
 assert L.identity(json.loads(lean('--run',here/'HostProgram.lean',data['manifest'])))==L.identity(load(folder+'program_output.json'))
 dest=tmp/'host';dest.mkdir()
 for p in data['replay_files']:
  b=raw(p);assert digest(b)==data['files'][p]
  f=dest/p;assert f.resolve().is_relative_to(dest.resolve())
  f.parent.mkdir(parents=True,exist_ok=True);f.write_bytes(b)
 rows=json.loads(raw(targets))['targets']
 assert lean('--run',here/'HostLabels.lean',dest/targets).decode().splitlines()==[r['claim_id']+' substituted' for r in rows]
 official=json.loads(raw(base+'empirical_validation.json'));assert official.pop('claim_id')==k
 for expected in [official,load(folder+'empirical_output.json')]:
  iso=expected['isolation_certificate']
  result=lean('--run',here/'HostObservation.lean',dest,expected['validated_seal_hash'],iso['host_platform'],iso['python_implementation'],pre,audit,targets,*data['replay_files'])
  assert L.identity(json.loads(result))==L.identity(expected)
 print('Matched all 5050 histories and both comparison sets, 256 decisions, 72 label assignments and both validation receipts.')
