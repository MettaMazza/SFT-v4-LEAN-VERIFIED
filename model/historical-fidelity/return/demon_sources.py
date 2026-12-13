"""Reconcile the two V1 domains with the later sealed resets. Never execute historical Python."""
import ast,hashlib,json,re
import formal_sources as F
from formal_sources import here,root,snap,load,L
from versions import digest
prefix='SFT-PHYS-THERMO-LANDAUER-'
keys=[prefix+'DEMON-TERMINAL-018',prefix+'EMPIRICAL-019']
def paths(i):
 return dict(completion='verification/'+['TURN_993_LANDAUER_DEMON','TURN_994_LANDAUER_POSTSEAL'][i]+'_COMPLETION.json',
             log='verification/'+['TURN_993_landauerdemon993','TURN_994_landauervalidation994'][i]+'_all_audit.log',
             driver='historical-fidelity/return/Demon'+['Reset','Thermal'][i]+'.lean')
def previous():
 result={}
 for repo,files in [('SFT-v1',['sftoe/core.py']+['secondary_investigation/'+x+y for x in ['demon_topological_stabilization','maxwells_demon'] for y in ['.py','_findings.md']]),('SFT-v2',['pure/MASTER.md'])]:
  meta=json.loads((here.parent/'lineage'/(repo+'-audit.json')).read_bytes())
  for p in files:
   b=(root/snap/repo/p).read_bytes()
   oid=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
   assert oid==meta['blobs'][p]
   result[str(snap/repo/p)]=dict(commit=meta['commit'],blob=oid)
   if p.endswith('/maxwells_demon.py'):
    t=ast.parse(b)
    for n in ['simulate_uncontrolled_fold','simulate_demon_controlled_fold']:
     s=ast.unparse(L.one(t,n))
     assert '1 if state >= half else 0' in s and 'state = fold(state)' in s
    assert 'if state > half:\n            state = take(state, half)\n        elif state == half:\n            state = ONE' in s
    assert 'Fraction(1, 109)' in ast.unparse(t) and ast.unparse(t).count('steps=100')>=4
   if repo=='SFT-v2':
    s='\n'.join(b.decode().splitlines()[6611:6634])
    assert 'atomic_cost + atomic_cost == ONE' in s and 'pre2 = ratio(image, ONE + ONE) + ratio(ONE, ONE + ONE)' in s
 return result
def orbit():
 # Closed form for the ordinary orbit. The driver must match it independently
 # for direct and feedback, with each of the two bit conventions.
 ns=[pow(2,i,109) for i in range(101)]
 assert ns.index(1,1)==36 and len(set(ns[:36]))==len(set(ns))==36
 assert all(ns[(36-i%36+i)%36]==1 and n*pow(2,36-i%36,109)%109==1 for i,n in enumerate(ns))
 assert all(2*n!=109 for n in ns) and sum(2*n>109 for n in ns[:-1])==49
 z=(49**49*51**51)**200
 assert 2**19993*z<100**20000<2**19995*z
 return dict(denominator=109,numerators_including_endpoint=ns,period=36,ones=49,zeros=51,frequency_entropy_rounded='0.9997')
def reference(raw,k,statement,manifest):
 def get(p):
  obj=json.loads(raw('claims/'+k+'/'+p+'.json'))
  assert obj.pop('claim_id')==k
  return obj
 reg=get('registration')
 registration=dict(claim_id=k,statement=statement,source_hash=manifest,evidence_mode='formal',
  root_theorems=['SFT-ROOT-THERE-IS-NO-NOTHING'],axioms=[],free_parameters=[],provenance=['forward_forcing'],
  **{a:reg[a] for a in ['title','branch','dependencies']})
 return dict(registration=registration,census=get('candidate_census'),controls=get('controls')['controls'],
             unknown_id='StopIteration',**{a:get('elimination_receipt')[a] for a in ['closure','decisions']})
def build(raw,rows):
 index={r['claim_id']:r for r in rows}
 result=dict(earlier=previous(),ordinary_reference=orbit(),entries={})
 for i,k in enumerate(keys):
  r=index[k];m=paths(i)
  cert=json.loads(raw(r['certificate_path']))
  expected=None if i else reference(raw,k,r['registered_statement'],cert['source_manifest_hash'])
  x=F.binding(raw,r,m,reconstructed=expected,distinct_result=True)
  x.update(exact_result=r['exact_result'],static=load(x['program'])['static_registration_statement'],statement=r['registered_statement'],origin='saved output' if i else 'reconstructed from pinned fields and checked against original seal')
  assert x['candidates']==[1024,256][i] and x['saved']==[143,98][i]
  result['entries'][k]=x
 return result
def audit():
 text=(root/'SFT/Historical/DemonReturn.lean').read_text()
 names=['HistoricalDemon.'+n for n in re.findall(r'^theorem (\w+)',text,re.M)]
 for i in range(2):names.extend(load(paths(i)['completion'])['audited_declarations'])
 return 'import SFT.Historical.DemonReturn\nimport SFT.Physics.LandauerDemonLedgerEvidence\nimport SFT.Physics.LandauerValidationValidation\n'+''.join('#print axioms '+n+'\n' for n in names)
def verify(raw,rows):
 assert build(raw,rows)==L.read('demon-evidence.json')
 assert audit()==(here/'DemonAudit.lean').read_text()
 print('B4 checked six early blobs, two seals, 1280 decisions, eight controls and 241 saved declaration reports. New Lean replay separate.')
def evidence():
 yield here/'demon_sources.py'
 yield here/'demon-evidence.json'
 for p in previous():yield root/p
 for x in L.read('demon-evidence.json')['entries'].values():
  for p in x['local']:yield root/p
def replay(raw,lean):
 names=re.findall(r'^#print axioms (\S+)',audit(),re.M)
 assert lean(here/'DemonAudit.lean').decode().splitlines()==["'"+n+"' does not depend on any axioms" for n in names]
 ns=orbit()['numerators_including_endpoint']
 expected=[f'{n} 109 {str(2*n>109).lower()}' for n in ns[:-1]]+[f'end {ns[-1]} 109']
 assert lean('--run',here/'DemonReplay.lean').decode().splitlines()==expected*4
 for i,k in enumerate(keys):
  x=L.read('demon-evidence.json')['entries'][k]
  expected=load(x['output']) if i else reference(raw,k,x['statement'],x['manifest'])
  assert L.identity(json.loads(lean('--run',root/paths(i)['driver'],x['manifest'])))==L.identity(expected)
 print('B4 Lean declarations, histories, inverses and both complete reset programmes matched.')
