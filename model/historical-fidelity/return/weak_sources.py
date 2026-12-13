"""Bind both electroweak records and prepare symmetric controls for the Lean readers."""
import copy,hashlib,itertools,json,re
from pathlib import Path
here=Path(__file__).resolve().parent
base='experiments/external_sources/physics/snapshots/'
old='pdg-electroweak-precision-source-record.json'
new='electroweak-measured-value-successor-source-record.json'
fields=[
 ('on-shell sin-squared theta-W','on_shell_sin_squared_center','on_shell_sin_squared_standard_uncertainty'),
 ('Z mass','z_mass_GeV','z_mass_standard_uncertainty_GeV'),
 ('W mass, PDG evaluation excluding the incompatible CDF 2022 input','compatible_w_mass_GeV','compatible_w_mass_standard_uncertainty_GeV'),
 ('W mass, world average using all measurements through 2023','all_input_w_mass_GeV','all_input_w_mass_standard_uncertainty_GeV')]
flags=['all_input_aggregate_contains_source_identified_incompatible_CDF_2022_input',
 'source_reports_including_CDF_2022_produces_very_poor_consistency',
 'all_input_aggregate_is_not_used_as_a_physical_target','all_source_rows_retained_unchanged']
label='on-shell-pass__compatible-w-mass-pass__all-input-w-mass-tension-retained'
changed='electroweak-comparison-classification-changed'
def sha(b):return hashlib.sha256(b).hexdigest()
def index(record):
 rows=[r for s in record['sources'] for r in s['rows']]
 assert len(rows)==4 and {r['quantity'] for r in rows}=={f[0] for f in fields}
 return {r['quantity']:r for r in rows}
def verify(raw,folder=None):
 if not __debug__:raise RuntimeError('Verification requires assertions')
 early=json.loads(raw(base+old));data=raw(base+new);late=json.loads(data)
 assert early['record_id']=='PDG-ELECTROWEAK-PRECISION-2024-2025'
 assert late['superseded_validation_claim_id']=='SFT-PHYS-VALIDATION-ELECTROWEAK-TERMINAL-003'
 physics=here.parents[1]/'SFT/Physics'
 old_code=(physics/'PrecisionValidationRecords.lean').read_text()
 new_code=(physics/'ElectroweakMeasuredRecords.lean').read_text()
 assert base+new in new_code and 'sha256:'+sha(data) in new_code
 assert len(early['sources'])==len(late['sources'])==2
 for s,t in zip(early['sources'],late['sources']):
  name=s['snapshot']
  assert Path(name).name==name and base+name==t['snapshot_path']
  assert s['source_id']==t['source_id']
  pdf=raw(base+name);digest=sha(pdf)
  assert digest==s['snapshot_sha256'] and 'sha256:'+digest==t['snapshot_hash']
  assert digest in old_code and digest in new_code
  if folder is not None:(folder/name).write_bytes(pdf)
 rows=index(early);target=late['registered_target']
 for name,c,w in fields:
  assert (rows[name]['central'],rows[name]['standard_uncertainty'])==(target[c],target[w])
 assert all(target[f] is True for f in flags)
 before=raw('sft/physics/precision_value_validation_v1.py').decode()
 after=raw('sft/physics/electroweak_measured_value_successor_validation_v1.py').decode()
 assert all(x in before for x in [label,changed,'"on_shell_weak_share_inside": True','"compatible_input_wz_inside": True','"all_input_wz_inside": False'])
 assert all(x in after for x in flags+['"all_input_WZ_squared_method_record"','empirical = all(value for key, value in analysis.items() if key not in non_boolean)'])
 cases=[]
 for bits in itertools.product([False,True],repeat=3):
  a,b=copy.deepcopy(early),dict(target)
  for move,i,value in zip(bits,[0,2,3],['0.22000','81',target[fields[2][1]]]):
   if move:
    name,c,_=fields[i];index(a)[name]['central']=b[c]=value
  cases.append(dict(case=''.join(str(int(x)) for x in bits),earlier=a,later=b))
 for f in flags:cases.append(dict(case=f,earlier=early,later=dict(target,**{f:False})))
 assert len(cases)==12 and cases[0]['earlier']==early and cases[0]['later']==target
 print('Both PDG files, four centres and four uncertainties match. Prepared eight centre combinations and four disclosure controls.',flush=True)
 return cases

def replay(raw,lean,folder):
 cases=verify(raw,folder)
 path=folder/'weak-cases.json'
 path.write_text(json.dumps(cases))
 output=lean('--run',here/'WeakPair.lean',path,folder)
 print(output.decode(),end='',flush=True)
 results=[json.loads(line) for line in output.splitlines()]
 assert [r['case'] for r in results]==[c['case'] for c in cases]
 # Check only after printing all outputs, including unexpected changes.
 for r in results:
  name=r['case'];prior=r['earlier'];later=r['later']
  a,b,c='000' if name in flags else name
  expected=[a=='0',b=='0',c=='1']
  assert [prior['outcomes'][k] for k in ['on_shell_weak_share_inside','compatible_input_wz_inside','all_input_wz_inside']]==expected
  assert prior['classification']==(label if expected==[True,True,False] else changed)
  assert r['later_empirical'] is (all(expected[:2]) and name not in flags)
  assert later['exact_partition'] is True
  for f,key in zip(flags,['incompatible_input_disclosure_retained','poor_consistency_disclosure_retained','inconsistent_aggregate_not_used_as_target','all_source_rows_retained']):
   assert later[key] is (name!=f)
