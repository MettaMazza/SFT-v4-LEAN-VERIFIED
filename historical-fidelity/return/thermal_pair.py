"""Bind both thermal measurement readers to the same observation record."""
import copy,json,re
from fractions import Fraction as F
from pathlib import Path
from cosmic_sources import canonical,code,literal,number,sha
here=Path(__file__).resolve().parent
root=here.parents[1]
verification=root/'verification'
report=verification/'TURN_1034_THERMAL_OBSERVATION_038_COMPLETION.json'
log=verification/'TURN_1034_thermalobservation1034_full_audit.log'
audit=here/'ThermalEarlierAudit.lean'
v1='sft/physics/thermal_history_validation_v1.py'
v2='sft/physics/thermal_history_measured_value_successor_validation_v1.py'
helium='primordial_helium_mass_fraction_'
positions='planck_tt_peak_multipoles'
widths='planck_tt_peak_multipole_uncertainties'
typed='analytic_quarter_and_physical_59_over_240_are_separately_typed'
projection='angular_projection_rows_are_method_records_not_exact_internal_mode_values'
def evidence():
 yield from (report,log,audit)
 for m in json.loads(report.read_text())['lean_source_sha256']:yield root/'SFT/Physics'/(m+'.lean')
def path(module):return re.search(r'def sourcePath : String := "([^"]+)"',code(module))[1]
def saved(key):return literal(re.search('def '+key+' : Value := (.+)',code('ThermalMeasuredInputProofs'))[1])
def keys():
 def fields(module):return set(re.findall(r'yes "([^"]+)"',re.search(r' let empirical := (.+)',code(module))[1]))
 early=fields('ThermalObservationValidation')|{'all_rows_retained'}
 late=fields('ThermalMeasuredValidation')
 assert len(early)==len(late)==10
 return early,late
def cases(target):
 rows=[]
 def add(label):
  t=copy.deepcopy(target)
  rows.append(dict(case=label,target=t))
  return t['original']['registered_target'],t['record']['methodological_boundary']
 add('archived')
 for label,c,w in [('helium control','0.2300','0.0001'),('quarter centred','0.25','0.0013'),
                   ('quarter touches upper','0.247','0.003'),('quarter below interval','0.26','0.0013'),
                   ('both inside','0.248','0.003'),('just below quarter','0.247','0.002999')]:
  x,_=add(label);x[helium+'central']=c;x[helium+'standard_uncertainty']=w
 add('temperature control')[0]['cmb_temperature_exponent_central']='1.100'
 add('count control')[0]['planck_detected_peak_count']=17
 for label,x in [('second overlaps','441.2'),('second touches','443.7'),('second separates','443.701')]:
  add(label)[0][positions][1]=x
 add('extra width')[0][widths].append('1')
 add('missing width')[0][widths].pop()
 add('analytic label')[0]['pdg_analytic_helium_partition_label']='changed'
 add('typing')[1][typed]=False
 add('projection')[1][projection]=False
 add('retention')[0]['all_registered_rows_retained']=False
 assert len({canonical(r['target']) for r in rows})==len(rows)==18
 return rows
def verify(raw):
 if not __debug__:raise RuntimeError('Assertions required')
 for m in ('ThermalObservationRecords','ThermalMeasuredRecords'):
  assert sha(raw(path(m)))==re.search(r'sha256:[0-9a-f]{64}',code(m))[0]
 a,b=[json.loads(raw(path(m))) for m in ('ThermalObservationRecords','ThermalMeasuredRecords')]
 target=saved('originalTarget')
 assert canonical(target)==canonical(dict(original=a,record=b))
 def sources(t):return {s['snapshot_path']:s['snapshot_hash'] for s in t['sources']}
 assert sources(a)==sources(b) and len(sources(a))==6
 for p,h in sources(a).items():assert sha(raw(p))==h,p
 for prefix in ['analytic','physical_isotope']:
  claim=b[prefix+'_claim_id'];data=raw('claims/'+claim+'/certificate.json')
  assert sha(data)==b[prefix+'_certificate_hash']
  cert=json.loads(data);receipt=json.loads(raw(cert['engine_receipt_path']))
  assert cert['claim_id']==receipt['claim_id']==claim and receipt['model_admitted'] is True
  assert receipt.pop('receipt_hash')==cert['engine_receipt_hash']==b[prefix+'_receipt_hash']==sha(canonical(receipt).encode())
 before,after=[raw(p).decode() for p in (v1,v2)]
 early,late=keys()
 assert all('analysis["'+k+'"]' in before for k in early)
 assert all('"'+k+'"' in after for k in late)
 assert all(s in before for s in ['zip(peak_centres, peak_widths)','not any(integer_overlap)','Fraction(1, 4) > helium_interval[1]','tampered["cmb_temperature_exponent_central"] = "1.100"'])
 assert 'len(peak_positions) == len(peak_position_uncertainties) == len(peak_amplitudes) == len(peak_amplitude_uncertainties) == 7' in after
 summary=json.loads(report.read_text());modules=summary['lean_source_sha256']
 assert summary['status']=='complete' and summary['claim_id']==b['superseded_validation_claim_id']
 assert summary['source_commit']=='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
 assert len(modules)==8
 for m,h in modules.items():assert sha(code(m).encode())=='sha256:'+h,m
 names=summary['audited_declarations']
 assert len(set(names))==len(names)==112 and 'SFT.Physics.ThermalObservationAnalysis.originalComparison' in names
 assert log.read_text().splitlines()==["'"+n+"' does not depend on any axioms" for n in names]
 assert audit.read_text()==''.join('import SFT.Physics.'+m+'\n' for m in modules)+'\n'+''.join('#print axioms '+n+'\n' for n in names)
 later_log=(verification/'TURN_1059_thermalmeasured1059_full_audit.log').read_text().splitlines()
 for theorem,result,failed in [('original','originalExpected',None),('vector','vectorExpected','physical_helium_59_over_240_passed'),('key','keyExpected','complete_peak_census_retained')]:
  assert "'SFT.Physics.ThermalMeasuredInputProofs."+theorem+"CompleteAnalysis' does not depend on any axioms" in later_log
  value=saved(result)
  assert number(value['physical_helium_exact'])==F(59,240)
  assert all(value[k] is (k!=failed) for k in late)
 print('Thermal comparison matched six shared snapshots, both upstream receipts, 112 earlier reports and three saved successor statements. Prepared 18 paired inputs.')
 return cases(target)

def check(rows,actual):
 early,late=keys()
 assert len(rows)==len(actual)==18
 for row,result in zip(rows,actual):
  label=row['case'];assert result['case']==label
  x=row['target']['original']['registered_target']
  a,b=result['earlier'],result['later']
  first=set();second=set()
  if label in ('quarter centred','quarter touches upper','quarter below interval','both inside'):first.add('exact_quarter_excluded')
  if label in ('quarter centred','quarter below interval','helium control'):second.add('physical_helium_59_over_240_passed')
  if label=='temperature control':
   first.add('exact_one_inside_temperature_interval');second.add('temperature_exponent_One_passed')
  if label=='count control':first.add('finite_eighteen_peak_record')
  if label in ('count control','extra width','missing width'):second.add('complete_peak_census_retained')
  if label=='missing width':first.add('complete_seven_tt_peaks')
  if label in ('second overlaps','second touches'):first.add('angular_integer_multiple_claim_rejected')
  if label=='analytic label':first.add('analytic_quarter_label_retained')
  if label=='typing':second.add('analytic_and_physical_helium_separately_typed')
  if label=='projection':second.add('projection_boundary_retained_without_mismatch_reward')
  if label=='retention':first.add('all_rows_retained');second.add('all_source_rows_retained')
  assert all(a[k] is (k not in first) for k in early),label
  assert all(b[k] is (k not in second) for k in late),label
  c,u=F(x[helium+'central']),F(x[helium+'standard_uncertainty'])
  assert list(map(number,a['helium_interval']))==list(map(number,b['physical_helium_interval']))==[c-u,c+u]
  assert number(a['analytic_quarter'])==F(1,4) and number(a['helium_gap_from_analytic_quarter'])==F(1,4)-c
  assert number(b['physical_helium_exact'])==F(59,240)
  assert a['temperature_exponent_interval']==b['temperature_exponent_interval']
  assert [number(v)*100000 for v in a['deuterium_interval']]==list(map(number,b['deuterium_scaled_interval']))
  assert [[number(x) for x in pair] for pair in a['peak_intervals']]==[[F(c)-F(u),F(c)+F(u)] for c,u in zip(x[positions],x[widths])]
  for case,key in [('archived','originalExpected'),('helium control','vectorExpected'),('count control','keyExpected')]:
   if label==case:assert canonical(b)==canonical(saved(key))
  print('Thermal',label,'earlier failed',sorted(first),'later failed',sorted(second))
def replay(raw,lean,tmp):
 rows=verify(raw)
 if lean(audit)!=log.read_bytes():raise ValueError('Earlier thermal audit differs')
 p=Path(tmp)/'thermal-inputs.json';p.write_text(json.dumps(rows))
 check(rows,[json.loads(line) for line in lean('--run',here/'ThermalPair.lean',p).splitlines()])

def changed_sources(raw):
 from functools import lru_cache
 read=lru_cache(None)(raw)
 old,new=path('ThermalObservationRecords'),path('ThermalMeasuredRecords')
 b=json.loads(read(new))
 mutations={old:lambda x:x.replace(b'0.2458',b'0.2459'),new:lambda x:x+b' ',
            v1:lambda x:x.replace(b'Fraction(1, 4) > helium_interval[1]',b'Fraction(1, 4) >= helium_interval[1]'),
            v2:lambda x:x.replace(b'len(peak_position_uncertainties) ==',b'len(peak_position_uncertainties) !=')}
 for prefix in ['analytic','physical_isotope']:mutations['claims/'+b[prefix+'_claim_id']+'/certificate.json']=lambda x:x+b' '
 for item in b['sources']:mutations[item['snapshot_path']]=lambda x:x+b' '
 for p,change in mutations.items():
  altered=change(read(p));assert altered!=read(p),p
  try:verify(lambda k:altered if k==p else read(k))
  except AssertionError:continue
  raise AssertionError('changed thermal exhibit accepted '+p)
 print(len(mutations),'changed thermal exhibits rejected')
