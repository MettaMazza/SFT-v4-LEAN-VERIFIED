"""Bind the paired cosmic readers to immutable targets and saved Lean statements."""
import ast,copy,hashlib,json,re
from fractions import Fraction
from pathlib import Path
here=Path(__file__).resolve().parent
physics=here.parents[1]/'SFT/Physics'
base='experiments/external_sources/physics/snapshots/'
old=base+'cosmic_transport_terminal-source-record.json'
new=base+'cosmic-transport-measured-value-successor-source-record.json'
v1='sft/physics/cosmic_component_transport_terminal_validation_v1.py'
v2='sft/physics/cosmic_transport_measured_value_successor_validation_v1.py'
def sha(b):return 'sha256:'+hashlib.sha256(b).hexdigest()
def code(module):return (physics/(module+'.lean')).read_text()
def canonical(x):return json.dumps(x,sort_keys=True,separators=(',',':'))
def literal(line):
 # Decode only the constructor grammar printed in CosmicMeasuredInputProofs.
 i=0
 def take(s):
  nonlocal i
  assert line.startswith(s,i),(i,line[i:i+36],s)
  i+=len(s)
 def scalar():
  nonlocal i
  x,i=json.JSONDecoder().raw_decode(line,i)
  return x
 def value():
  for tag,typ in [('text',str),('boolean',bool),('integer',int)]:
   if line.startswith('.'+tag+' ',i):
    take('.'+tag+' ')
    if typ is int:take('(')
    x=scalar()
    if typ is int:take(')')
    assert type(x) is typ
    return x
  obj=line.startswith('.object ',i)
  take('.object [' if obj else '.array [')
  out={} if obj else []
  while not line.startswith(']',i):
   if out:take(',')
   if obj:
    take('(');k=scalar();take(',')
    assert isinstance(k,str) and k not in out
    out[k]=value();take(')')
   else:out.append(value())
  take(']')
  return out
 result=value()
 assert i==len(line)
 return result
def keys():
 early=json.loads(re.search(r'def requiredChecks : List String := (\[.*?\])',code('CosmicComponentTransportMeasurement'),re.S)[1])
 later=re.findall(r'yes "([^"]+)"',re.search(r'^ let empirical := (.+)$',code('CosmicMeasuredValidation'),re.M)[1])
 assert len(early)==7 and len(later)==11
 return set(early),set(later)
def number(v):
 assert set(v)=={'numerator','denominator'} and all(type(x) is int for x in v.values())
 return Fraction(v['numerator'],v['denominator'])
def saved():
 s=code('CosmicMeasuredInputProofs')
 return {k:literal(v) for k,v in re.findall(r'^def (\w+) : Value := (.+)$',s,re.M)}
def verify(raw):
 if not __debug__:raise RuntimeError('Assertions required')
 a,b=[json.loads(raw(p)) for p in (old,new)]
 assert b['registered_target_source']==dict(path=old,hash=sha(raw(old)),complete_original_rows_retained=True)
 assert sha(raw(new)) in code('CosmicMeasuredRecords') and sha(raw(old)) in code('CosmicComponentTransportMeasurement')
 paths={r['snapshot_path']:r['snapshot_hash'] for r in b['sources']}
 assert len(paths)==6 and len(a['sources'])==5
 for r in a['sources']:assert paths[r['snapshot_path']]==r['snapshot_hash']
 for p,h in paths.items():assert sha(raw(p))==h,p
 claim=b['formal_claim_id']
 cert_bytes=raw('claims/'+claim+'/certificate.json')
 assert sha(cert_bytes)==b['formal_certificate_hash']
 cert=json.loads(cert_bytes);receipt=json.loads(raw(cert['engine_receipt_path']))
 assert receipt['claim_id']==cert['claim_id']==claim and receipt['model_admitted'] is True
 assert receipt.pop('receipt_hash')==b['formal_receipt_hash']==cert['engine_receipt_hash']==sha(canonical(receipt).encode())
 early,late=keys()
 before,after=[ast.unparse(ast.parse(raw(p))) for p in (v1,v2)]
 assert all(t in before for t in ["'3.1 sigma' in adverse['statement']","'2.8 to 4.2 sigma' in adverse['statement']","adverse['status'] =="])
 assert all(t in after for t in ["'w0-wa' in desi['statement']",'while True:','if mean_upper < 1:', 'if mean_lower >= 1:', 'refinements += 1',"['central'] = '1000'","'transition_redshift_center': '1.50'"])
 assert all("record['"+k+"']" in before for k in early)
 assert len(a['cosmic_chronometers']['rows'])==32
 budget=a['present_budget']
 for key,expected in [('matter',(3055,3167)),('vacuum',(6833,6945))]:
  c,u=[Fraction(budget[key+'_'+f]) for f in ('central','standard_uncertainty')]
  assert (c-u,c+u)==tuple(Fraction(n,10000) for n in expected)
 prior=saved()
 table(a,prior)
 assert canonical(prior['originalTarget'])==canonical(dict(original=a,record=b))
 log=(here.parents[1]/'verification/TURN_1057_cosmicmeasured1057_full_audit.log').read_text().splitlines()
 source=code('CosmicMeasuredInputProofs')
 for theorem,analysis,result,fail,n in [
  ('originalCompleteAnalysis','originalAnalysis','originalExpected',set(),3),
  ('originalHControlAnalysis','hAnalysis','hControlExpected',{'chronometer_unit_residual_passed'},0),
  ('originalTransitionControlAnalysis','transitionAnalysis','transitionControlExpected',{'onset_inside_Haridasu_transition_interval'},3)]:
  assert f'theorem {theorem} : {analysis} = .ok {result} := rfl' in source
  assert "'SFT.Physics.CosmicMeasuredInputProofs."+theorem+"' does not depend on any axioms" in log
  value=prior[result]
  assert all(value[k] is (k not in fail) for k in late)
  assert list(map(number,value['planck_ratio_interval']))==[Fraction(6833,3167),Fraction(1389,611)]
  rc=value['residual_certificate']
  assert rc['refinements']==n and rc['row_count']==32
  assert number(rc['mean_squared_residual_lower'])<=number(rc['mean_squared_residual_upper'])
  if rc['unit_mean_squared_residual_passed']:assert number(rc['mean_squared_residual_upper'])<1
  else:assert number(rc['mean_squared_residual_lower'])>=1
 # The adapter changes only how the certificate is obtained.
 tail=code('CosmicMeasuredMeasurement').split('def exactCosmicAnalysis ',1)[1].split('end SFT.Physics.CosmicMeasuredMeasurement')[0]
 assert 'def analysisUsing (reader : Value → Except String Certificate) '+tail.replace('← registeredResidual original','← reader original') in code('HistoricalCosmicRun')
 rows=[]
 def add(label):
  target=copy.deepcopy(prior['originalTarget'])
  rows.append(dict(case=label,target=target))
  return target['original'],target['record']
 add('archived')
 x,_=add('H control');x['cosmic_chronometers']['rows'][0]['central']='1000'
 _,y=add('transition control');y['corrected_acceleration_target'].update(transition_redshift_center='1.50',transition_redshift_lower_uncertainty='0.01',transition_redshift_upper_uncertainty='0.01')
 for token in ['3.1 sigma','2.8 to 4.2 sigma','w0-wa']:
  x,_=add('omit '+token);d=x['adverse_current_evidence'];d['statement']=d['statement'].replace(token,'omitted')
 add('change status')[0]['adverse_current_evidence']['status']='changed'
 add('change DESI identity')[0]['adverse_current_evidence']['source_id']='changed'
 add('change alternate identity')[0]['acceleration']['source_id']='changed'
 add('move older transition')[0]['acceleration']['transition_redshift_central']='1.50'
 add('remove retention declaration')[1]['registered_target_source']['complete_original_rows_retained']=False
 for label,observed in [('late pass','18.8'),('late rejection','19')]:
  x,_=add(label)
  x['hubble_reference'].update(central='10',standard_uncertainty='0.1')
  x['cosmic_chronometers']['rows']=[dict(redshift='1',central=observed,standard_uncertainty='1') for _ in range(32)]
 assert len({canonical(r['target']) for r in rows})==len(rows)==13
 print('Matched both cosmic targets, six snapshots, the inherited receipt and three historical Lean analysis statements. Prepared 13 paired inputs.')
 return rows

def check(rows,actual):
 early,late=keys()
 prior=saved()
 assert len(actual)==len(rows)
 baseline=actual[0]
 for case,r in zip(rows,actual):
  label=case['case'];assert r['case']==label
  left,right=r['earlier'],r['later']
  first=set();second=set()
  if label in ('omit 3.1 sigma','omit 2.8 to 4.2 sigma','change status','change DESI identity'):first.add('desi_adverse_row_retained')
  if label in ('omit w0-wa','change DESI identity'):second.add('DESI_model_comparison_retained')
  if label=='change alternate identity':second.add('alternate_reconstruction_retained')
  if label=='move older transition':first.add('transition_passed')
  if label=='remove retention declaration':second.add('complete_original_rows_retained')
  if label=='H control':first.add('all_thirty_two_chronometers_pass')
  if label in ('H control','late rejection'):second.add('chronometer_unit_residual_passed')
  if label=='transition control':second.add('onset_inside_Haridasu_transition_interval')
  assert all(left[k] is (k not in first) for k in early),label
  assert all(right[k] is (k not in second) for k in late),label
  assert r['earlier_required'] is (not first)
  synthetic=label in ('late pass','late rejection')
  assert r['initial_decided'] is (not synthetic) and r['fuel']==(8 if synthetic else 4)
  cert=right['residual_certificate']
  assert cert['row_count']==len(left['chronometer_rows'])==32
  assert cert['all_rows_contributed_once'] is True and cert['root_enclosures_exact'] is True
  assert cert['unit_mean_squared_residual_passed'] is right['chronometer_unit_residual_passed']
  lower,upper=[number(cert['mean_squared_residual_'+k]) for k in ['lower','upper']]
  assert lower<=upper and (upper<1 if cert['unit_mean_squared_residual_passed'] else lower>=1)
  if synthetic:assert 4<=cert['refinements']<8
  elif label!='H control':
   assert cert==baseline['later']['residual_certificate']
   assert left['chronometer_rows']==baseline['earlier']['chronometer_rows']
  for oldkey,newkey in [('planck_ratio_interval','planck_ratio_interval'),('vacuum_tension_interval','static_state_magnitude_interval')]:
   assert list(map(Fraction,left[oldkey]))==list(map(number,right[newkey]))
  for name,k in [('archived','originalExpected'),('H control','hControlExpected'),('transition control','transitionControlExpected')]:
   if label==name:assert canonical(right)==canonical(prior[k])
  print('Cosmic',label,'earlier failed',sorted(first),'later failed',sorted(second),'refinements',cert['refinements'])

def replay(raw,lean,tmp):
 rows=verify(raw)
 audit=here/'CosmicAudit.lean'
 expected=["'"+line.split()[-1]+"' does not depend on any axioms" for line in audit.read_text().splitlines() if line.startswith('#print axioms ')]
 assert len(expected)==8 and lean(audit).decode().splitlines()==expected
 path=Path(tmp)/'cosmic-inputs.json'
 path.write_text(json.dumps(rows))
 check(rows,[json.loads(line) for line in lean('--run',here/'CosmicPair.lean',path).splitlines()])

def excerpt(text):
 start=text.index('Row | z_i | H_i | σ_i | E²_i | [a_i,b_i]/8\n')
 end=text.index('\n956. Complete criticality',start)
 return text[start:end]

def table(a,prior):
 text=(here/'cosmic-excerpt.txt').read_text()
 assert 'matter [3055,3167]/10000 and vacuum [6833,6945]/10000' in text
 assert 'vacuum/matter ∈ [6833/3167,1389/611]' in text
 records=a['cosmic_chronometers']['rows']
 log=(here/'residuals.log').read_text().splitlines()
 high=[]
 for i,r in enumerate(records,1):
  n,z,h,u,e,bracket=text.splitlines()[i].split(' | ')
  assert n==str(i)
  values=[Fraction(r[k]) for k in ('redshift','central','standard_uncertainty')]
  assert list(map(Fraction,[z,h,u]))==values
  assert 16*Fraction(e)==11+5*(1+Fraction(z))**3
  l,t=map(int,re.fullmatch(r'\[(\d+),(\d+)\]/8',bracket).groups())
  assert t==l+1 and l*l<=64*Fraction(e)<t*t
  parts=re.fullmatch(r'z=(\S+) observed=(\S+) width=(\S+) squared residual in \[([^,]+),([^\]]+)\]',log[i-1]).groups()
  assert list(map(Fraction,parts[:3]))==values
  lo,hi=map(Fraction,parts[3:])
  assert 0<=lo<=hi and (hi<1 or lo>1)
  if lo>1:high.append(i)
 assert len(high)==4
 cert=prior['originalExpected']['residual_certificate']
 for k,v in [('lower',232098),('upper',897597)]:
  assert v<=1000000*number(cert['mean_squared_residual_'+k])<v+1
 assert '3 | [232098/1000000,232099/1000000] | [897597/1000000,897598/1000000]' in text
 print('Matched all 32 manuscript rows, root brackets and saved residual intervals. Rows above one:',high)
 return high

def changed_sources(raw):
 from functools import lru_cache
 read=lru_cache(None)(raw)
 a,b=[json.loads(read(p)) for p in (old,new)]
 cert='claims/'+b['formal_claim_id']+'/certificate.json'
 receipt=json.loads(read(cert))['engine_receipt_path']
 changes={old:lambda x:x.replace(b'0.3111',b'0.3112'),
          new:lambda x:x.replace(b'-0.52',b'-0.51'),
          cert:lambda x:x+b' ',receipt:lambda x:x.replace(b'"model_admitted": true',b'"model_admitted": false'),
          v1:lambda x:x.replace(b'3.1 sigma',b'3.2 sigma'),
          v2:lambda x:x.replace(b'mean_upper < 1',b'mean_upper <= 1')}
 for item in b['sources']:changes[item['snapshot_path']]=lambda x:x+b' '
 for path,change in changes.items():
  changed=change(read(path));assert changed!=read(path),path
  try:verify(lambda p:changed if p==path else read(p))
  except AssertionError:continue
  raise AssertionError('changed source accepted '+path)
 print(len(changes),'changed cosmic exhibits rejected')
