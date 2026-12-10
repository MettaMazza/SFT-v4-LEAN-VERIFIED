"""Trace the two empirical conjunctions and send identical observations to Lean."""
import ast,copy,hashlib,json,re
from pathlib import Path
here=Path(__file__).resolve().parent
root=here.parents[1]
physics=root/'SFT/Physics'
saved=root/'verification'
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
metadata=[('1051','CRITICAL_OBSERVATION_048','CriticalObservation','Measurement'),
          ('1058','CRITICAL_MEASURED_056','CriticalMeasured','AnalysisProofs')]
def sha(b):return hashlib.sha256(b).hexdigest()
def evidence():
 for turn,name,module,proof in metadata:
  receipt=saved/f'TURN_{turn}_{name}_COMPLETION.json'
  log=saved/f'TURN_{turn}_{module.lower()}{turn}_full_audit.log'
  yield receipt;yield log
  for stem in json.loads(receipt.read_text())['lean_source_sha256']:
   yield physics/(stem+'.lean')
def archived():
 count=0
 for turn,name,module,proof in metadata:
  r=json.loads((saved/f'TURN_{turn}_{name}_COMPLETION.json').read_text())
  assert r['source_commit']==pin and r['status']=='complete'
  for stem,digest in r['lean_source_sha256'].items():
   assert sha((physics/(stem+'.lean')).read_bytes())==digest,stem
   count+=1
  log=(saved/f'TURN_{turn}_{module.lower()}{turn}_full_audit.log').read_text().splitlines()
  decl='SFT.Physics.'+module+proof+'.originalCompleteAnalysis'
  names=r['audited_declarations']
  assert decl in names and len(set(names))==len(names)=={'1051':112,'1058':131}[turn]
  assert sorted(log)==sorted("'"+k+"' does not depend on any axioms" for k in names)
 assert count==17
def keys(module):
 code=(physics/(module+'Validation.lean')).read_text()
 [expr]=re.findall(r'^ let empirical := (.+)$',code,re.M)
 names=re.findall(r'yes "([^"]+)"',expr)
 assert expr==' && '.join('yes "'+k+'"' for k in names) and len(names)==len(set(names))
 return names
def assignment(tree,name):
 [value]=[a.value for a in ast.walk(tree) if isinstance(a,ast.Assign) and
          any(isinstance(t,ast.Name) and t.id==name for t in a.targets)]
 return value
def matches(expr,source):
 return ast.dump(expr)==ast.dump(ast.parse(source,mode='eval').body)
def snapshot(raw,module):
 code=(physics/(module+'Records.lean')).read_text()
 path=re.search(r'def sourcePath : String := "([^"]+)"',code)[1]
 b=raw(path);digest='sha256:'+sha(b)
 assert digest==re.search(r'sha256:[0-9a-f]{64}',code)[0]
 return path,digest,json.loads(b)
def verify(raw):
 if not __debug__:raise RuntimeError('Source verification requires assertions')
 archived()
 path,digest,old=snapshot(raw,'CriticalObservation')
 _,_,new=snapshot(raw,'CriticalMeasured')
 ref=new['registered_target_source']
 assert (ref['path'],ref['hash'],ref['all_original_rows_retained'])==(path,digest,True)
 before=ast.parse(raw('sft/physics/criticality_universality_turbulence_validation_v1.py'))
 after=ast.parse(raw('sft/physics/criticality_measured_value_successor_validation_v1.py'))
 first=keys('CriticalObservation');second=keys('CriticalMeasured')
 assert len(first)==20 and set(first)==set(ast.literal_eval(assignment(before,'empirical_keys')))
 assert matches(assignment(before,'empirical'),'all((analysis[key] for key in empirical_keys))')
 assert matches(assignment(after,'empirical'),'all((value for (key, value) in analysis.items() if key not in non_boolean))')
 excluded=ast.literal_eval(assignment(after,'non_boolean'))
 [body]=[f for f in ast.walk(after) if isinstance(f,ast.FunctionDef) and f.name=='exact_criticality_analysis']
 result=body.body[-1].value
 terms={ast.literal_eval(k):v for k,v in zip(result.keys,result.values)}
 assert len(second)==9 and set(second)==terms.keys()-excluded
 assert matches(terms['complete_residual_exact_value'],'complete_mean == Fraction(5286961, 10584000)')
 assert matches(terms['complete_manganite_residual_below_One'],'complete_mean < 1')
 t=old['registered_target']
 rows={r['sample']:r for r in t['manganite_rows']}
 assert list(rows)==new['manganite_complete_structural_key']['sample_ids'] and len(rows)==5
 assert t['manganite_measurement_denominator']==100
 assert rows['La00']['delta_uncertainty']==rows['La02']['delta_uncertainty']==20
 # Equal widths make exchanging these two centres an exact permutation of terms.
 cases=[]
 def add(name,changes):
  target=copy.deepcopy(t)
  for r in target['manganite_rows']:
   for component,x in changes.get(r['sample'],{}).items():
    r[component+'_center']=x
  cases.append(dict(case=name,target=target))
 add('original',{})
 add('correct-La02',{'La02':dict(gamma=100,delta=300)})
 add('improve-La00',{'La00':dict(delta=300)})
 add('exchange-deltas',{'La00':dict(delta=rows['La02']['delta_center']),'La02':dict(delta=rows['La00']['delta_center'])})
 add('reflect-La02',{'La02':dict(gamma=92,delta=266)})
 add('all-centred',{k:dict(beta=50,gamma=100,delta=300) for k in rows})
 add('historical-displacement',{'La02':dict(gamma=200)})
 add('earlier-direction-control',{'La00':dict(gamma=140)})
 record={k:new[k] for k in ['registered_target_source','manganite_complete_structural_key','methodological_boundary']}
 print('Criticality matched 17 saved module hashes, 112 earlier and 131 later saved axiom entries, the shared target and both empirical condition lists.',flush=True)
 return dict(record=record,earlier_keys=first,later_keys=second,cases=cases)

def replay(raw,lean,folder):
 request=verify(raw)
 path=folder/'critical-pairs.json'
 path.write_text(json.dumps(request))
 output=lean('--run',here/'CriticalPair.lean',path)
 print(output.decode(),end='',flush=True)
 results=[json.loads(line) for line in output.splitlines()]
 assert [x['case'] for x in results]==[x['case'] for x in request['cases']]
 # Predictions about the gates are tested only after all outputs are printed.
 pattern='manganite_expected_matches_exact'
 misses={pattern,'manganite_nonmatch_retained','manganite_nonmatch_gamma_rejects','manganite_nonmatch_delta_rejects'}
 exact={'complete_residual_exact_value'}
 high=exact|{'complete_manganite_residual_below_One'}
 expected={'original':(set(),set()),'correct-La02':(misses,exact),
  'improve-La00':(set(),exact),'exchange-deltas':({pattern,'manganite_nonmatch_delta_rejects'},set()),
  'reflect-La02':(set(),set()),'all-centred':(misses,exact),
  'historical-displacement':(set(),high),'earlier-direction-control':({pattern},high)}
 for row in results:
  for side in ['earlier','later']:
   assert row[side+'_failed']==[k for k in request[side+'_keys'] if row[side][k] is False]
  assert (set(row['earlier_failed']),set(row['later_failed']))==expected[row['case']],row['case']
  assert [x['sample'] for x in row['later']['material_rows']]==['La00','La02','La04','La06','La08']
  assert all(set(x['residuals'])=={'beta','gamma','delta'} for x in row['later']['material_rows'])
