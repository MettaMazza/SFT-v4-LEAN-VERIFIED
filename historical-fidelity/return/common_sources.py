"""Check the two original disclosures and prepare copies for the paired Lean readers."""
import ast,copy,hashlib,json,re
from pathlib import Path
from fractions import Fraction

here=Path(__file__).resolve().parent
physics=here.parents[1]/'SFT/Physics'
base='experiments/external_sources/physics/snapshots/common-scale-'
old=base+'axis-source-record.json'
new=base+'measured-value-successor-source-record.json'
low='complete_explicit_low_transfer_rows_printed_page_25'
schemes='complete_scheme_rows_printed_page_23'
name='NuTeV-DIS-on-shell'
gap='NuTeV_adverse_interval_above_terminal_on_shell'
flags={'NuTeV_extraction_retained_unchanged':'NuTeV_extraction_retained',
       'NuTeV_extraction_is_not_a_required_mismatch_or_SFT_result':'NuTeV_not_rewarded_as_mismatch',
       'all_source_rows_retained_unchanged':'all_source_rows_retained'}
def sha(b):return 'sha256:'+hashlib.sha256(b).hexdigest()
def code(module):return (physics/(module+'.lean')).read_text()
def earlier_keys():
 return json.loads(re.search(r'def requiredAnalysis : List String := (\[.*\])',code('CommonScaleAxisValidation'))[1])
def later_keys():
 return re.findall(r'yes "([^"]+)"',re.search(r'^ let empirical := (.+)$',code('CommonMeasuredValidation'),re.M)[1])
def verify(raw):
 if not __debug__:raise RuntimeError('Assertions required')
 for path,module in [(old,'CommonScaleAxisMeasurement'),(new,'CommonMeasuredRecords')]:
  assert '("'+path+'","'+sha(raw(path))+'")' in code(module)
 a,b=[json.loads(raw(p)) for p in (old,new)]
 assert b['formal_claim_id']=='SFT-PHYS-SCALE-COMMON-AXIS-TERMINAL-030'
 assert 'replaces the mismatch-as-success use' in b['correction_scope']
 for prefix in ['formal','electroweak_successor','coupling_running']:
  claim=b[prefix+'_claim_id']
  cert_bytes=raw('claims/'+claim+'/certificate.json')
  if prefix!='coupling_running':assert sha(cert_bytes)==b[prefix+'_certificate_hash']
  cert=json.loads(cert_bytes)
  receipt=json.loads(raw(cert['engine_receipt_path']))
  assert receipt['claim_id']==cert['claim_id']==claim and receipt['model_admitted'] is True
  identity=receipt.pop('receipt_hash')
  assert identity==cert['engine_receipt_hash']==b[prefix+'_receipt_hash']
  assert sha(json.dumps(receipt,sort_keys=True,separators=(',',':')).encode())==identity
 w=a['sources'][0]
 t=b['registered_target']
 pdf=w['snapshot_path']
 assert b['sources'][0]['snapshot_path']==pdf
 assert sha(raw(pdf))==w['snapshot_hash']==b['sources'][0]['snapshot_hash']
 assert w['scope_rows']['NuTeV_tension_and_interpretation_concerns_retained'] is True
 assert w['figure_10_1_printed_page_26']['displayed_measurement_classes']==t['displayed_measurement_classes']
 for src,dst,key in [(schemes,'scheme_rows','scheme'),(low,'low_transfer_rows','row_id')]:
  assert len(w[src])==len(t[dst])==len({r[key] for r in w[src]})==4
  for x,y in zip(w[src],t[dst]):
   assert (x[key],x['central'],x['standard_uncertainty'])==(y[key],y['center'],y['standard_uncertainty'])
 assert all(t[k] is True for k in flags)
 assert w[low][0]['row_id']==name and w[schemes][0]['scheme']=='on-shell'
 assert [(r['central'],r['standard_uncertainty']) for r in [w[low][0],w[schemes][0]]]==[('0.2277','0.0016'),('0.22342','0.00009')]
 certs={}
 for c in a['inherited_admitted_evidence']:
  path=c['certificate_path'];data=raw(path);key=c['claim_id']
  assert sha(data)==c['certificate_hash'] and c['certificate_hash'] in code('CommonScaleAxisMeasurement')
  v=json.loads(data)
  assert v['claim_id']==key and v['controls_passed'] is True and v['all_measurement_rows_preserved'] is True
  certs[key]={f:v[f] for f in ['controls_passed','all_measurement_rows_preserved']}
 assert len(certs)==3
 before=ast.parse(raw('sft/physics/common_scale_axis_terminal_validation_v1.py'))
 after=ast.parse(raw('sft/physics/common_scale_measured_value_successor_validation_v1.py'))
 law=ast.parse(raw('sft/physics/common_scale_measured_value_successor_v1.py'))
 assert any(isinstance(n,ast.Assign) and ast.unparse(n.targets[0])=='SOURCE_HASH' and ast.literal_eval(n.value)==sha(raw(new)) for n in law.body)
 for tree in [before,after]:
  assert 'if hash_file(root / relative) != expected:' in ast.unparse(tree)
 required=[ast.literal_eval(n.value) for n in ast.walk(before) if isinstance(n,ast.Assign)
           and ast.unparse(n.targets[0])=='required_true' and gap in ast.unparse(n.value)]
 assert len(required)==1 and list(required[0])==earlier_keys() and len(required[0])==13
 assert "controls = all((analysis[key] is True for key in required_true))" in ast.unparse(before)
 def terms(tree,key):
  [d]=[n for n in ast.walk(tree) if isinstance(n,ast.Dict) and any(isinstance(k,ast.Constant) and k.value==key for k in n.keys)]
  return {ast.literal_eval(k):ast.unparse(v) for k,v in zip(d.keys,d.values)}
 assert terms(before,gap)[gap]=="nutev[0] > schemes['on-shell'][1]"
 later=terms(after,'NuTeV_extraction_retained')
 assert set(later)-{'scheme_intervals','low_transfer_intervals'}==set(later_keys()) and len(later_keys())==13
 for k,out in flags.items():assert later[out]=="target['"+k+"'] is True"
 assert later['complete_low_transfer_rows']=='len(low) == 4'
 assert 'onShell.2.blt nutev.1' in code('CommonScaleAxisMeasurement')
 assert 'low.length == 4' in code('CommonMeasuredAnalysis')
 # Project only fields consumed by exactMeasurementAnalysis. Preserve both original files in full.
 weak={k:copy.deepcopy(w[k]) for k in [low,schemes,'figure_10_1_printed_page_26','scope_rows']}
 original=dict(earlier=dict(weak_source=weak,inherited_certificates=certs),later=t)
 rows=[]
 def add(label):
  row=copy.deepcopy(original);row['case']=label;rows.append(row)
  return row['earlier']['weak_source'],row['later']
 add('archived')
 for label,value in [('overlap','0.22510'),('touch','0.22511'),('above','0.22512'),('below','0.22000')]:
  left,right=add(label)
  left[low][0]['central']=right['low_transfer_rows'][0]['center']=value
 for k in flags:
  _,right=add(k);right[k]=False
 for label in ['rename','remove','duplicate']:
  left,right=add(label)
  for group in (left[low],right['low_transfer_rows']):
   if label=='remove':group.pop(0)
   else:group[0]['row_id']='unrelated' if label=='rename' else group[1]['row_id']
 for label,group,index,value in [('miss terminal',schemes,0,'0.20000'),('miss APV',low,3,'0.24000')]:
  left,right=add(label)
  left[group][index]['central']=value
  right['scheme_rows' if group==schemes else 'low_transfer_rows'][index]['center']=value
 assert w[low][3]['row_id']=='Cesium-atomic-parity-violation'
 # Read the actual mutation literals from the two original validator bodies.
 for label,tree,var,group,index,expected in [
  ('030 terminal control',before,'tampered',schemes,0,{'central':'0.24000','standard_uncertainty':'0.00001'}),
  ('054 terminal control',after,'tampered_terminal',schemes,0,{'center':'0.22000'}),
  ('054 APV control',after,'tampered_apv',low,3,{'center':'0.2300','standard_uncertainty':'0.0001'})]:
  later_group='scheme_rows' if group==schemes else 'low_transfer_rows'
  prefix=var+("['weak_source']['"+group+"']" if tree is before else "['"+later_group+"']")+f'[{index}]'
  edits={ast.unparse(n.targets[0]):ast.literal_eval(n.value) for n in ast.walk(tree)
         if isinstance(n,ast.Assign) and ast.unparse(n.targets[0]).startswith(var+'[')}
  assert edits=={prefix+'['+repr(k)+']':v for k,v in expected.items()}
  left,right=add(label)
  for key,value in expected.items():
   left[group][index]['central' if key=='center' else key]=value
   right[later_group][index]['center' if key=='central' else key]=value
 for row in rows[1:]:
  assert row['later']!=t
  changed=dict(b,registered_target=row['later'])
  assert sha(json.dumps(changed,sort_keys=True,separators=(',',':')).encode())!=sha(raw(new))
 assert len(rows)==16 and len({r['case'] for r in rows})==16
 print('Common scale matched eight centres, eight uncertainties, the shared PDF and three inherited certificates. Prepared 16 paired inputs.',flush=True)
 return rows

def check(rows,actual):
 assert len(rows)==len(actual)==16
 for row,result in zip(rows,actual):
  label=row['case'];assert result['case']==label
  early=result['earlier'];late=result['later']
  failures=set()
  if label in flags:failures.add(flags[label])
  if label in ('remove','duplicate'):failures.add('complete_low_transfer_rows')
  if label in ('miss terminal','030 terminal control','054 terminal control'):failures.add('terminal_inside_on_shell_interval')
  if label in ('miss APV','054 APV control'):failures.add('support_eight_inside_APV_interval')
  if label=='054 APV control':failures.add('APV_interval_above_MS_Z')
  for key in later_keys():assert late[key] is (key not in failures),(label,key)
  assert result['later_required'] is (not failures),label
  for group,source,key in [('scheme_intervals','scheme_rows','scheme'),('low_transfer_intervals','low_transfer_rows','row_id')]:
   expected={}
   for item in row['later'][source]:
    c,u=map(Fraction,(item['center'],item['standard_uncertainty']))
    expected[item[key]]=[dict(numerator=x.numerator,denominator=x.denominator) for x in (c-u,c+u)]
   assert json.dumps(late[group],sort_keys=True)==json.dumps(expected,sort_keys=True),label
  if label in ('rename','remove','duplicate'):
   assert early=={'error':'KeyError: '+name},label
   continue
  analysis=early['analysis']
  for group in ['scheme_intervals','low_transfer_intervals']:
   assert json.dumps(analysis[group],sort_keys=True)==json.dumps(late[group],sort_keys=True)
  failures=set()
  if label in ('overlap','touch','below','030 terminal control'):failures.add(gap)
  if label in ('miss terminal','030 terminal control','054 terminal control'):failures.add('terminal_inside_on_shell_interval')
  if label in ('miss APV','054 APV control'):failures.add('leading_support_eight_inside_APV_interval')
  if label=='054 APV control':failures.add('APV_interval_strictly_above_MS_Z')
  for key in earlier_keys():assert analysis[key] is (key not in failures),(label,key)
  assert early['required'] is (not failures),label
def replay(raw,lean,tmp):
 rows=verify(raw)
 saved_checks(raw,rows)
 driver,log,_=saved_files()
 if lean(driver)!=log.read_bytes():raise ValueError('Saved common-scale analysis output differs')
 path=Path(tmp)/'common-input.json';path.write_text(json.dumps(rows))
 actual=[json.loads(x) for x in lean('--run',here/'CommonPair.lean',path).splitlines()]
 check(rows,actual)
 for r in actual:print('Common scale',r['case'],r['earlier'].get('required',r['earlier'].get('error')),r['later_required'])

def changed_sources(raw):
 """Ensure each changed exhibit is caught before any paired execution."""
 import functools
 read=functools.lru_cache(None)(raw)
 a,b=json.loads(read(old)),json.loads(read(new))
 cert='claims/'+b['formal_claim_id']+'/certificate.json'
 receipt=json.loads(read(cert))['engine_receipt_path']
 mutations={
  old:lambda x:x+b' ',new:lambda x:x.replace(b'0.2277',b'0.2278'),
  cert:lambda x:x+b' ',receipt:lambda x:x.replace(b'"model_admitted": true',b'"model_admitted": false'),
  a['sources'][0]['snapshot_path']:lambda x:x+b' ',
  a['inherited_admitted_evidence'][1]['certificate_path']:lambda x:x+b' ',
  'sft/physics/common_scale_axis_terminal_validation_v1.py':lambda x:x.replace(b'nutev[0] > ',b'nutev[0] >= '),
  'sft/physics/common_scale_measured_value_successor_validation_v1.py':lambda x:x.replace(b'len(low) == 4',b'len(low) == 3')}
 for path,change in mutations.items():
  altered=change(read(path))
  assert altered!=read(path),path
  try:verify(lambda p:altered if p==path else read(p))
  except AssertionError:continue
  raise AssertionError('changed source accepted '+path)
 print(len(mutations),'common-scale source changes rejected')

def saved_files():
 folder=here.parents[1]/'verification'
 return [folder/('TURN_1056_commonmeasured1056_analysis_'+suffix) for suffix in ('cases.lean','cases.log','report.json')]

def saved_checks(raw,rows):
 driver,log,report=saved_files()
 summary=json.loads(report.read_text())
 assert summary['status']=='PASS' and summary['all_fifteen_fields'] is True
 assert sha(raw('sft/physics/common_scale_measured_value_successor_validation_v1.py'))=='sha256:'+summary['source_sha256']
 assert sha((physics/'CommonMeasuredAnalysis.lean').read_bytes())=='sha256:'+summary['lean_sha256']
 inputs=[line for line in driver.read_text().splitlines() if line.startswith('#eval ')]
 outputs=[json.loads(line) for line in log.read_text().splitlines()]
 assert len(inputs)==len(outputs)==summary['cases']==55
 assert sum('ok' in r for r in outputs)==30
 for r in outputs:
  if 'error' in r:assert set(r)=={'error'} and isinstance(r['error'],str)
  else:
   assert set(r)=={'ok'} and set(r['ok'])==set(later_keys())|{'scheme_intervals','low_transfer_intervals'}
   assert all(type(r['ok'][k]) is bool for k in later_keys())
 def literal(x):
  v=Fraction(x)
  return f'(normalize ({v.numerator}) {v.denominator} (by decide))'
 def group(data,key):
  return '['+','.join('⟨'+json.dumps(x[key])+','+literal(x['center'])+','+literal(x['standard_uncertainty'])+'⟩' for x in data)+']'
 keys=['below_W_effective_theory_and_beta_sign_change_retained','threshold_matching_discontinuities_retained',
       'complete_strong_and_electromagnetic_vector_receipt_retained',*flags]
 indexed={r['case']:r['later'] for r in rows}
 for i,label in [(1,'archived'),(51,list(flags)[0]),(52,list(flags)[1]),(53,list(flags)[2]),(54,'054 APV control')]:
  t=indexed[label]
  values=[group(t['scheme_rows'],'scheme'),group(t['low_transfer_rows'],'row_id'),
          json.dumps(t['displayed_measurement_classes']),*[json.dumps(t[k]) for k in keys]]
  assert inputs[i-1]=='#eval IO.println (render (enc (exactAnalysis ⟨'+','.join(values)+'⟩)))',i
  result=outputs[i-1]['ok']
  failed={k for k in later_keys() if not result[k]}
  want={flags[label]} if label in flags else set()
  if i==54:want={'APV_interval_above_MS_Z','support_eight_inside_APV_interval'}
  assert failed==want
  for source,key,field in [('scheme_rows','scheme','scheme_intervals'),('low_transfer_rows','row_id','low_transfer_intervals')]:
   expected={}
   for x in t[source]:
    c,u=Fraction(x['center']),Fraction(x['standard_uncertainty'])
    expected[x[key]]=[[v.numerator,v.denominator] for v in (c-u,c+u)]
   assert result[field]==expected
 print('Matched five paired inputs to historical Lean results, including both failed APV conditions in case 54.')
