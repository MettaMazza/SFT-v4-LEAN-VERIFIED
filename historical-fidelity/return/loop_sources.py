"""Exact reference arithmetic, provenance and expected Lean outputs."""
import json,re
from fractions import Fraction as F
from pathlib import Path as P
from git_evidence import object_id
from versions import digest
here=P(__file__).resolve().parent
root=here.parents[1];physics=root/'SFT/Physics';v=root/'verification'
snap=root/'publication/emergency/riemann-comparison/original-snapshots'
early={'SFT-v1':['sftoe/core.py','sftoe/proof.py'],'SFT-v2':['pure/MASTER.md','pure/ratio.py']}
pairs=[(v/'TURN_894_FINITE_LOOP_COMPLETION.json',v/'TURN_894_finiteloop894_audit.log'),
       (v/'TURN_898_LOOP_VALIDATION_COMPLETION.json',v/'TURN_898_finiteloopvalidation898_audit.log')]
native=v/'TURN_898_finiteloopvalidation898_empirical_output.json'
base='experiments/external_sources/physics/snapshots/'
record=base+'relativistic-field-source-record.json'
claim='claims/SFT-PHYS-VALIDATION-FINITE-LOOPS-003/empirical_validation.json'
laws=['sft/physics/relativistic_field_'+x+'_v1.py' for x in ['laws','validation']]
pdf='pdg-2025-electroweak-model.pdf'
report=here/'loop-evidence.json'
def evidence():
 return [native,here/'loop_sources.py',report,here/'test_loop_comparison.py',*(snap/k/f for k,files in early.items() for f in files),*(here.parent/'lineage'/(k+'-audit.json') for k in early),*(p for pair in pairs for p in pair)]
def history():
 out={}
 for k,files in early.items():
  meta=json.loads((here.parent/'lineage'/(k+'-audit.json')).read_bytes())
  out[k]=dict(commit=meta['commit'],files={})
  for f in files:
   oid=object_id('blob',(snap/k/f).read_bytes())
   assert oid==meta['blobs'][f],f
   out[k]['files'][f]=oid
 return out
def saved():
 modules={};names=[]
 for a,b in pairs:
  doc=json.loads(a.read_bytes())
  assert doc['status']=='complete' and doc['axiom_dependencies']==[]
  reports=re.findall(r"(?m)^'([^']+)' does not depend on any axioms$",b.read_text())
  assert sorted(reports)==sorted(doc['audited_declarations']),b
  names.extend(reports)
  for k,sha in doc['lean_source_sha256'].items():
   assert digest((physics/(k+'.lean')).read_bytes())=='sha256:'+sha,k
   modules[k]=sha
 return modules,list(dict.fromkeys(names))
def audit():
 modules,names=saved()
 imports=['SFT.Physics.'+k for k in sorted(modules)]
 for mod,ns in [('Historical.LoopComparison','HistoricalLoopComparison'),('Physics.HistoricalRadiative','SFT.Physics.HistoricalRadiative')]:
  imports.append('SFT.'+mod)
  src=(root/'SFT'/(mod.replace('.','/')+'.lean')).read_text()
  checks=re.findall(r'(?m)^theorem (\w+)',src)
  assert checks
  names.extend(ns+'.'+x for x in checks)
 return ''.join('import '+k+'\n' for k in imports)+''.join('#print axioms '+n+'\n' for n in names)
def series(n):
 s=sum(F(1,k*k) for k in range(1,n+1))
 d=1-F(1,2**n)
 return dict(n=n,s=str(s),d=str(d),s_early=1<s<2,s_late=0<s<1,d_early=1<d<2,d_late=0<d<1)
def bands():
 def a(q,n):return sum(F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n))
 lo,hi=16*a(5,6)-4*a(239,7),16*a(5,7)-4*a(239,6)
 l,h=F(141421356,10**8),F(141421357,10**8)
 assert l*l<2<h*h and F('3.14159265')<lo<hi<F('3.14159266')
 out=[]
 for g,m in [(11663779,34522),(11663785,34522),(11663791,34522),(11663785,17261),(11663785,69044)]:
  t=3*F(g,10**12)*F(m,200)**2/8
  out.append(dict(g=g,m=m,lo=str(t/h/hi**2),hi=str(t/l/lo**2)))
 assert F('.009335')<F(out[0]['lo'])<F(out[2]['hi'])<F('.009345')
 return out
def controls(r):
 from copy import deepcopy
 label='ok '+r['complete_classification']['finite_loops']
 for k in ['favourable','unfavourable','no_label','no_prose','scope_reversed','unknown_file','short_controls']:
  x=deepcopy(r);inner=label;outer='ok true'
  if k in ('favourable','unfavourable'):
   x['complete_classification']['finite_loops']=k
   inner='ok '+k;outer='error authoritative relativistic-field classification changed'
  if k=='no_label':
   del x['complete_classification']['finite_loops']
   inner=outer='error authoritative classification row is missing'
  if k=='no_prose':del x['sources'][3]['rows'][1]
  if k=='scope_reversed':x['unfavorable_and_scope_controls'][-1]='opposite scope asserted'
  if k=='unknown_file':x['sources'][3]['snapshot']='unrecognized.pdf'
  if k=='short_controls':
   x['unfavorable_and_scope_controls'].pop()
   inner=outer='error complete unfavorable-control vector changed'
  yield k,x,['error relativistic-field source record identity changed',inner,outer]
def build(raw):
 modules,names=saved()
 r=json.loads(raw(record));src=(physics/'FieldAuthoritativeRecords.lean').read_text()
 assert digest(raw(record)) in src
 files=[s for s in r['sources'] if s.get('snapshot')]
 assert len(files)==4 and files[-1]['snapshot']==pdf
 for s in files:
  assert digest(raw(base+s['snapshot']))==s['snapshot_hash'] and s['snapshot_hash'] in src
 c=json.loads(raw(claim))
 assert c.pop('claim_id')==claim.split('/')[1] and c==json.loads(native.read_bytes()) and c['passed'] is True
 return dict(scope='Saved reports and independent rational references. All new Lean checks await replay. The PDG example is an added comparison.',origins=history(),modules=modules,saved_names=len(names),
  sources={p:digest(raw(p)) for p in [record,claim,*laws,*[base+s['snapshot'] for s in files]]},
  series=[series(n) for n in [1,2,6,20,21,64]],bands=bands(),expected_controls={k:y for k,x,y in controls(r)})
def verify(raw):
 assert build(raw)==json.loads(report.read_bytes())
 assert audit()==(here/'LoopComparisonAudit.lean').read_text()
 print('Loop source identities, historical reports, receipt and rational references checked. Lean replay pending.',flush=True)
def compare(lines):
 it=iter(lines);data=json.loads(report.read_bytes())
 for row in data['series']:
  n,s,d,q=next(it).split()
  assert int(n)==row['n'] and F(s)==F(row['s']) and F(d)==F(q)==F(row['d'])
 for _ in range(4):assert next(it)=='error loop depth must be a positive generated count'
 for b in data['bands']:assert list(map(F,next(it).split()))==[F(b['lo']),F(b['hi'])]
 assert json.loads(next(it))==json.loads(native.read_bytes())
 for y in data['expected_controls'].values():assert [next(it) for _ in range(3)]==y
 assert list(it)==['error FileNotFoundError: '+pdf,'error relativistic-field component snapshot identity changed']
def replay(raw,lean,tmp):
 lean(here/'LoopComparisonAudit.lean')
 folder=P(tmp)/'loop-review';folder.mkdir()
 (folder/'original.json').write_bytes(raw(record))
 r=json.loads(raw(record));c=json.loads(raw(claim));i=c['isolation_certificate']
 for s in r['sources']:
  if s.get('snapshot'):(folder/s['snapshot']).write_bytes(raw(base+s['snapshot']))
 names=[]
 for k,x,_ in controls(r):
  names.append(k);(folder/k).write_text(json.dumps(x))
 compare(lean('--run',here/'LoopPair.lean',folder,c['validated_seal_hash'],i['host_platform'],i['python_implementation'],*names).decode().splitlines())
