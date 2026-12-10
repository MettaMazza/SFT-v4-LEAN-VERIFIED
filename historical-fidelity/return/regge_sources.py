"""Bind the earlier spacing test and the resonance comparison to their own records."""
import ast,copy,json,re
from fractions import Fraction as F
from pathlib import Path
from cosmic_sources import code,literal,number,sha,canonical
here=Path(__file__).resolve().parent
root=here.parents[1]
physics=root/'SFT/Physics'
verification=root/'verification'
report=verification/'TURN_960_HADRON_REGGE_COMPLETION.json'
log=verification/'TURN_960_hadronregge960_all_audit.log'
audit=here/'ReggeEarlierAudit.lean'
base='experiments/external_sources/physics/snapshots/hadron-regge-'
old=base+'successor-source-record.json'
new=base+'measured-value-successor-source-record.json'
v1='sft/physics/hadron_regge_successor_validation_v1.py'
v2='sft/physics/hadron_regge_measured_value_successor_validation_v1.py'
def evidence():
 yield from (report,log,audit)
 for m in json.loads(report.read_text())['lean_source_sha256']:yield physics/(m+'.lean')
def value(module,key):
 return literal(re.search(r'^def '+key+r' : Value := (.+)$',code(module),re.M)[1])
def expected(key):return value('ReggeMeasuredInputProofs',key)
def ordered(x):return json.dumps(x,separators=(',',':'))
def inputs(raw):
 a,b=map(lambda p:json.loads(raw(p)),(old,new))
 assert ordered(a)==ordered(value('HadronReggeRecords','registeredRecord'))
 assert ordered(b)==ordered(expected('originalTarget'))
 assert a['custody']['development_targets_already_known'] is b['custody']['development_targets_already_known'] is True
 left=a['sources']['pdg_2025_meson_summary']['reported_record']+[a['sources']['pdg_2025_rho5_listing']['reported_record']]
 right=[v['reported_record'] for v in b['sources'].values()]
 assert len(left)==len(right)==5
 for i,(x,y) in enumerate(zip(left,right),1):
  assert x['spin_J']==y['spin_J']==i
  for k in ('state','JPC','mass_MeV'):assert x[k]==y[k]
  assert x['standard_uncertainty_MeV']==y['mass_standard_uncertainty_MeV']
 assert left[-1]['measurement_document']=='ALDE 95' and 'single ALDE 95' in right[-1]['table_status']
 return right
def intervals(rows):
 mass=[];support=[]
 for r in rows:
  m,u,w,l=[F(r[k]) for k in ['mass_MeV','mass_standard_uncertainty_MeV','width_MeV','width_lower_uncertainty_MeV']]
  mass.append((m-u,m+u));support.append((m+u-(w-l)/2,m-u+(w-l)/2))
 return mass,support
def squared(bounds):return [(l*l/1000000,h*h/1000000) for l,h in bounds]
def excerpt(text):
 start=text.index('The complete exact squared intervals are\n')
 end=text.index('\nSource correspondence:',start)
 a=text[start:end]
 start=text.index('State | m | σ | Γ | u | Γ_min | E_− | E_+ | Q(J)')
 return a+'\n'+text[start:text.index('\nPinned V3:',start)]
def check_table(rows):
 text=(here/'regge-excerpt.txt').read_text()
 mass,support=intervals(rows)
 sq=squared(mass)
 steps=[(b[0]-a[1],b[1]-a[0]) for a,b in zip(sq,sq[1:])]
 for k,bounds in [('S',sq),('D',steps)]:
  for i,want in enumerate(bounds,1):
   field=re.search(k+'_'+str(i)+r'=\[([^\]]+)\]',text)[1]
   field=field.replace('10^{10}','10000000000').replace('10^8','100000000').replace('10^6','1000000')
   assert tuple(map(F,field.split(',')))==want,(k,i,field,want)
 assert max(l for l,h in steps)>min(h for l,h in steps)
 proof=code('HistoricalReggeWindows')
 assert [(100*l,100*h) for l,h in mass]==ast.literal_eval(re.search(r'def massWindows .*?\n  (\[.*\])',proof)[1])
 assert [(100*l,100*h) for l,h in support]==[(int(l),int(h)) for l,h in re.findall(r'Window (\d+) (\d+) den',proof)]
 assert 2*sq[1][0]-sq[0][1]-sq[2][1]==F(116119699,10**10)
 assert [F(r['width_upper_uncertainty_MeV']) for r in rows]==[F('0.8'),5,10,15,100]
 original=expected('originalExpected');displaced=expected('displacedExpected')
 assert all(v is True for k,v in original.items() if k!='row_results')
 assert [r['inside_measured_resonance_support'] for r in displaced['row_results']]==[True,False,True,True,True]
 lines=text.split('E_+ | Q(J)\n')[1].splitlines()
 for i,(r,saved) in enumerate(zip(rows,original['row_results'])):
  state,*values=lines[i].split(' | ')
  assert state==r['state']==saved['state']
  m,u,w,l=[F(r[k]) for k in ['mass_MeV','mass_standard_uncertainty_MeV','width_MeV','width_lower_uncertainty_MeV']]
  assert list(map(F,values))==[m,u,w,l,w-l,*support[i],F(3+6*i,5)]
  assert number(saved['minimum_measured_width_MeV'])==w-l
  assert number(saved['exact_squared_carrier_GeV2'])==F(3+6*i,5)
  assert tuple(map(number,saved['most_restrictive_energy_interval_MeV']))==support[i]
  assert tuple(map(number,saved['most_restrictive_squared_interval_GeV2']))==squared(support)[i]
 for line,hits in [([F(59+110*i,100) for i in range(5)],[4]),([F(3+6*i,5) for i in range(5)],[5])]:
  for bounds,want in [(mass,hits),(support,[1,2,3,4,5])]:
   assert [i for i,(x,(l,h)) in enumerate(zip(line,squared(bounds)),1) if l<=x<=h]==want

def bindings():
 return dict(re.findall(r'\("([^"]+)","(sha256:[0-9a-f]{64})"\)',code('ReggeMeasuredRecords')))
def label():
 return re.search(r'def label : String := "([^"]+)"',code('HadronReggeMeasurement'))[1]
def verify(raw):
 if not __debug__:raise RuntimeError('Assertions required')
 bound=bindings()
 assert len(bound)==4 and old in bound and new in bound
 for path,h in bound.items():
  data=raw(path);assert sha(data)==h,path
  if path.startswith('claims/'):
   c=json.loads(data);r=json.loads(raw(c['engine_receipt_path']))
   assert r['claim_id']==c['claim_id']==path.split('/')[1] and r['model_admitted'] is True
   assert r.pop('receipt_hash')==c['engine_receipt_hash']==sha(canonical(r).encode())
 rows=inputs(raw)
 check_table(rows)
 early,late=[ast.parse(raw(p)) for p in (v1,v2)]
 constants={n.targets[0].id:n.value for n in early.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
 assert ast.literal_eval(constants['MEASURED_LABEL'])==label()
 assert ast.literal_eval(constants['SOURCE_HASH'])==bound[old]
 assert 'if exact_common_step_exists(root):' in ast.unparse(early)
 assert "if rows[-1]['table_status'] != 'OMITTED FROM SUMMARY TABLE':" in ast.unparse(early)
 assert "'OMITTED FROM SUMMARY TABLE' in rows[-1]['table_status']" in ast.unparse(late)
 assert "target['sources'].values()" in ast.unparse(late)
 assert "['width_MeV'] = '107'" in ast.unparse(late) and rows[1]['width_MeV']=='107'
 assert "['mass_MeV'] = '1000'" in ast.unparse(late) and rows[1]['mass_MeV']=='1318.2'
 assert 'except ValueError:' in ast.unparse(late)
 assert 'if Text.equal e "Regge spin ordering changed"' in code('ReggeMeasuredValidation')
 summary=json.loads(report.read_text())
 assert summary['status']=='complete' and summary['source_commit']=='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
 modules=summary['lean_source_sha256']
 assert len(modules)==13
 for m,h in modules.items():assert sha((physics/(m+'.lean')).read_bytes())=='sha256:'+h,m
 names=summary['audited_declarations']
 assert len(set(names))==len(names)==249
 assert log.read_text().splitlines()==["'"+n+"' does not depend on any axioms" for n in names]
 assert 'SFT.Physics.HadronReggeMeasurement.originalClassification' in names
 assert audit.read_text()==''.join('import SFT.Physics.'+m+'\n' for m in modules)+'\n'+''.join('#print axioms '+n+'\n' for n in names)
 later_log=(verification/'TURN_1059_reggemeasured1059_full_audit.log').read_text().splitlines()
 for n,body in [('original','exactReggeAnalysis originalTarget = .ok originalExpected'),('displaced','displacedAnalysis = .ok displacedExpected'),('missing','missingAnalysis = .error "Regge spin ordering changed"')]:
  assert 'theorem '+n+'CompleteAnalysis : '+body+' := rfl' in code('ReggeMeasuredInputProofs')
  assert "'SFT.Physics.ReggeMeasuredInputProofs."+n+"CompleteAnalysis' does not depend on any axioms" in later_log
 print('Regge records matched five masses and their uncertainties, two certificates, 13 earlier modules and 249 saved reports.')
 return rows

def changed_sources(raw):
 from functools import lru_cache
 read=lru_cache(None)(raw)
 b=json.loads(read(new));b['sources']=dict(reversed(list(b['sources'].items())))
 assert canonical(b)==canonical(json.loads(read(new))) and ordered(b)!=ordered(json.loads(read(new)))
 changes={k:lambda x:x+b' ' for k in bindings()}
 changes[new]=lambda x:ordered(b).encode()
 changes[v1]=lambda x:x.replace(b'if exact_common_step_exists(root):',b'if not exact_common_step_exists(root):')
 changes[v2]=lambda x:x.replace(b'"OMITTED FROM SUMMARY TABLE" in',b'"OMITTED FROM SUMMARY TABLE" ==')
 for path,change in changes.items():
  changed=change(read(path));assert changed!=read(path),path
  try:verify(lambda p:changed if p==path else read(p))
  except AssertionError:continue
  raise AssertionError('changed source accepted '+path)
 print(len(changes),'changed Regge exhibits rejected')

def check(rows,result):
 assert result['classification']=={'ok':label()}
 assert result['status suffix']=={'error':'rho5 omission status was concealed'}
 assert result['changed centres']=={'error':'registered adverse exact-spacing result changed'}
 assert result['changed steps intersect'] is True and result['same canonical rendering'] is True
 earlier=result['earlier']
 assert earlier['common_step_intersection_exists'] is False
 mass,_=intervals(rows);sq=squared(mass)
 assert len(earlier['trajectory_rows'])==5
 for i,r in enumerate(earlier['trajectory_rows']):
  assert r['state']==rows[i]['state'] and r['spin_J']==i+1
  assert tuple(map(F,r['mass_interval_MeV']))==mass[i]
  assert tuple(map(F,r['squared_mass_interval_GeV2']))==sq[i]
 assert [tuple(map(F,x)) for x in earlier['successive_squared_mass_step_intervals_GeV2']]==[(b[0]-a[1],b[1]-a[0]) for a,b in zip(sq,sq[1:])]
 actual=result['later']
 original=expected('originalExpected')
 want={'original':{'ok':original},'displaced':{'ok':expected('displacedExpected')},'upper width':{'ok':original}}
 for k in ['missing','reversed']:want[k]={'error':'Regge spin ordering changed'}
 want['empty support']={'error':'most restrictive resonance-support intersection is empty'}
 for label_,key in [('fit disclosure','no_fit_declared'),('width disclosure','no_widening_declared')]:
  want[label_]={'ok':dict(original,**{key:False})}
 for k,status in [('short status','OMITTED FROM SUMMARY TABLE'),('absent status','single ALDE 95 mass and width record')]:
  changed=copy.deepcopy(original);changed['row_results'][-1]['table_status']=status
  changed['rho5_omission_retained']=k=='short status';want[k]={'ok':changed}
 changed=copy.deepcopy(original);changed['row_results'][3]['JPC']='4--';changed['natural_parity_vector']=False
 want['parity']={'ok':changed}
 changed=copy.deepcopy(original);row=changed['row_results'][3]
 def rat(x):return dict(numerator=x.numerator,denominator=x.denominator)
 lo,hi=F(3657,2),F(4211,2)
 row.update(minimum_measured_width_MeV=rat(309),most_restrictive_energy_interval_MeV=list(map(rat,[lo,hi])),
            most_restrictive_squared_interval_GeV2=[rat((x/1000)**2) for x in [lo,hi]])
 want['lower width']={'ok':changed}
 assert set(actual)==set(want)
 for k in want:assert canonical(actual[k])==canonical(want[k]),k
def replay(raw,lean):
 rows=verify(raw)
 if lean(audit)!=log.read_bytes():raise ValueError('Earlier Regge audit differs')
 path=here/'ReggeAudit.lean'
 names=[x.split()[-1] for x in path.read_text().splitlines() if x.startswith('#print axioms ')]
 assert len(names)==7 and lean(path).decode().splitlines()==["'"+n+"' does not depend on any axioms" for n in names]
 check(rows,json.loads(lean('--run',here/'ReggePair.lean')))
 print('Both Regge readers, twelve successor cases and seven window declarations checked.')
