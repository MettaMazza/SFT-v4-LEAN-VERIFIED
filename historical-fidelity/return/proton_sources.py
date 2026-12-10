"""Source bindings and rational witnesses for the proton comparisons. Never execute archived engines."""
import json,re
from fractions import Fraction as F
from pathlib import Path as P
from git_evidence import object_id
from versions import digest
here=P(__file__).resolve().parent
root=here.parents[1];physics=root/'SFT/Physics';v=root/'verification'
snap=root/'publication/emergency/riemann-comparison/original-snapshots'
early={'SFT-v1':['sftoe/core.py','sftoe/proof.py','sftoe/particles.py','sftoe/constants.py','MASTER.md'],
       'SFT-v2':['particle_validation.py','sftoe/proof.py','pure/MASTER.md','pure/magnitude.py','pure/ratio.py']}
pairs=[(v/'TURN_927_PROTON_PRECISION_VALIDATION_COMPLETION.json',v/'TURN_927_protonprecisionvalidation927_audit.log'),
       (v/'TURN_940_TERMINAL_PROTON_COMPLETION.json',v/'TURN_940_terminalproton940_all_audit.log')]
base='experiments/external_sources/physics/snapshots/'
old=base+'matter-flavour-source-record.json'
new=base+'matter-flavour-terminal-proton-source-record.json'
laws=['sft/physics/matter_flavour_'+x+'_v1.py' for x in ['validation','terminal_proton_laws','terminal_proton_execution','terminal_proton_validation']]
report=here/'proton-evidence.json'
def evidence():
 return [here/'proton_sources.py',report,here/'test_proton.py',*(snap/k/f for k,files in early.items() for f in files),*(here.parent/'lineage'/(k+'-audit.json') for k in early),*(p for pair in pairs for p in pair)]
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
 checks=['SFT.Physics.HistoricalProton.'+n for n in re.findall(r'(?m)^theorem (\w+)',(physics/'HistoricalProton.lean').read_text())]
 assert checks
 return ''.join('import SFT.Physics.'+k+'\n' for k in ['HistoricalProton',*sorted(modules)])+''.join('#print axioms '+n+'\n' for n in checks+names)
def frac(q):return str(q.numerator)+'/'+str(q.denominator)
def poly(q):return q**3-q**2+q/6-F(1,485)
def sign_pair(l,h):
 assert 0<l<h and poly(l)*poly(h)<0
def brackets(name):
 s=(physics/(name+'.lean')).read_text().split('def refinedBrackets :')[1].split('\n')[0]
 values=[F(int(a),int(b)) for a,b in re.findall(r'normalize [(]?(\d+)[)]? (\d+)',s)]
 assert len(values)==6
 for i,n in enumerate([13,193,793]):
  a,b=values[2*i:2*i+2];sign_pair(a,b)
  assert F(n,1000)<a<b<F(n+1,1000)
 return values
def witnesses(fine):
 # Isolate the unique fine-grid cell by a tangent estimate. Check both
 # signs exactly. Three disjoint sign changes exhaust the cubic's roots.
 d=1000*2**60;out=[]
 for i,n in enumerate([13,193,793]):
  sign_pair(F(n,1000),F(n+1,1000))
  t=fine[2*i];x=t-poly(t)/(3*t*t-2*t+F(1,6));a=int(x*d)
  assert n*2**60<=a<(n+1)*2**60
  sign_pair(F(a,d),F(a+1,d))
  out.append(F(2*a+1,2*d))
 return out
def flags(p,t):
 l,h=p;a,b=t
 if l>h or a>b:raise ValueError('reversed interval')
 return [l<=b and a<=h,a<=l and h<=b]
def interval(c,u):
 c,u=F(c),F(u)
 if u<0:raise ValueError('negative uncertainty')
 return c-u,c+u
def inverse(k):
 assert 1<=k<=4
 r=[250,175,245,343][:k];d=F(r.pop())
 while r:d=r.pop()+1/d
 return 128+9*(d+1)/d
def build(raw):
 origins=history();modules,names=saved()
 assert digest(raw(old))=='sha256:6e56fcdd94371ebf396b9600a1431fd448075f69073572b9cb0660959329b9fe'
 assert digest(raw(new))=='sha256:a2fd002521902242e3db10eac896389d2190f88169b827c3575640e9a31f2790'
 [a]=[q for q in json.loads(raw(old))['sources'] if q['source_id']=='NIST-CODATA-2022-ALL-CONSTANTS']
 later=json.loads(raw(new));b=later['source'];custody=later['custody']
 assert custody['development_target_already_known'] and custody['target_inaccessible_during_prediction_execution'] and not custody['measurement_selects_formal_survivor']
 assert a['snapshot_path']==b['snapshot_path']
 data=raw(a['snapshot_path'])
 assert digest(data)==a['snapshot_hash']==b['snapshot_hash']=='sha256:77fb90e66c40db3e6eb16630bc9c88e4c7c8beddbe5e71be406f2f26e3f67e67'
 [line]=[s for s in data.decode().splitlines() if s.startswith('proton-electron mass ratio ')]
 _,c,u=re.split('  +',line.strip());c=c.replace(' ','');u=u.replace(' ','')
 for row in [a['rows']['proton_electron_mass_ratio'],b['row']]:
  assert (row['value'],row['standard_uncertainty'])==(c,u)
 assert (c,u)==('1836.152673426','0.000000032')
 target=interval(c,u);coarse=brackets('ProtonComparison');fine=brackets('TerminalProtonComparison')
 roots=witnesses(fine);pure=1/(3*roots[0]**2)
 assert F(4850)<(pure/F('1836.15')-1)*10**6<F(4950)
 scaled=2*(918+F(76336945,10**9));fallback=F(93827208816,51099895)
 assert abs(scaled-fallback)<F(1,10**6) and scaled>target[1]
 lines=['root '+frac(x) for x in roots];results={}
 def add(name,p):
  f=flags(p,target)
  results[name]=dict(bounds=list(map(frac,p)),overlap=f[0],contained=f[1])
  lines.append(' '.join([name,*map(frac,p),*map(lambda t:str(t).lower(),f)]))
 add('pure',(pure,pure));add('external',(scaled,scaled))
 for tag,values in [('coarse',coarse),('fine',fine)]:
  el,eh,ml,mh=values[:4]
  bare=(1/(3*eh**2),1/(3*el**2))
  corrected=(bare[0]-1/(3*ml**2),bare[1]-1/(3*mh**2))
  def dress(p,k,transport):
   alpha=1/inverse(k);r=1-F(53,30)*alpha**2*(1+F(2,135)*alpha*transport)
   assert 0<r<1
   return tuple(x*r for x in p)
  add(tag+' bare',bare);add(tag+' muon',corrected);add(tag+' no-muon',dress(bare,4,True))
  for k in range(1,5):
   lines.append('inverse '+str(k)+' '+frac(inverse(k)))
   for transport,label in [(False,'leading'),(True,'full')]:
    add(f'{tag} {label} {k}',dress(corrected,k,transport))
 assert all(x['overlap']==x['contained']==(' full ' in name) for name,x in results.items())
 controls=[]
 for centre,width in [(c,u),('1836.3254488124','0.000000001'),('1836.3254488124','0.000000000001'),('1836.1526734253128','0.00000000000005'),('1836.24','0.1'),('100','0.1'),('1836.15267389','0.000001')]:
  t=interval(centre,width)
  p,q=[flags(list(map(F,results[k]['bounds'])),t) for k in ['coarse muon','fine full 4']]
  gates=['rejected' if p[0] else 'retained','retained' if q[1] else 'rejected']
  controls.append(dict(centre=centre,width=width,earlier=p,later=q,labels=gates))
  lines.append(' '.join([centre,width,*[str(x).lower() for x in p+q],*gates]))
 return dict(scope='Rational reference checks. Only the original target is an observation. Alternate formula combinations are diagnostics. Fresh Lean replay is pending.',origins=origins,modules=modules,saved_names=len(names),sources={k:digest(raw(k)) for k in [old,new,a['snapshot_path'],*laws]},custody=custody,root_midpoints=list(map(frac,roots)),fallback=frac(fallback),results=results,controls=controls,expected=lines)
def verify(raw):
 assert build(raw)==json.loads(report.read_bytes())
 assert audit()==(here/'ProtonAudit.lean').read_text()
 print('Proton sources, cubic sign witnesses, both precisions and seven paired target expectations checked. Lean replay pending.',flush=True)
def compare(lines):
 expected=json.loads(report.read_bytes())['expected']
 if len(lines)!=len(expected):raise ValueError(('proton line count',len(lines),len(expected)))
 for i,(a,b) in enumerate(zip(lines,expected),1):
  if a!=b:raise ValueError(('proton comparison',i,a,b))
def replay(lean):
 lean(here/'ProtonAudit.lean')
 compare(lean('--run',here/'ProtonPair.lean').decode().splitlines())
