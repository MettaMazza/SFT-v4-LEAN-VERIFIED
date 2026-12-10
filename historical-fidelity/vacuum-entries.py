"""Instantiate the project's eight-axis grammar with pinned declarative vocabulary."""
from pathlib import Path as P
import re,json,os
os.chdir(P(__file__).resolve().parents[1])
template=P('SFT/Physics/VacuumLocalDriveEntryGrammar.lean').read_text()
specs=json.loads(P('historical-fidelity/vocabulary.json').read_text())
names=['Physics.VacuumRecurrenceWork','Physics.VacuumRecurrenceBoundary','EngineeringTranslation.VacuumRecurrenceProtocol']
old='carrier drive relation floor ledger measurement record extension'.split()
q=lambda x:json.dumps(x,ensure_ascii=False)
for name,s in zip(names,specs):
 axes=s['axes'];assert len(axes)==8
 namespace='SFT.'+name+'EntryGrammar'
 fields=['axis'+a[0].capitalize() for a in axes]
 labels=dict(zip(old,fields))
 labels.update({k.capitalize():v[0].upper()+v[1:] for k,v in list(labels.items())})
 literals={}
 for k,a in zip(old,axes):
  bad,good=re.search(r'def '+k+r'Name .*?rejected => "([^"]+)"\s+\| .admitted => "([^"]+)"',template,re.S).groups()
  reason=re.search(r'"'+re.escape(bad)+r'" then "([^"]+)"',template)[1]
  literals.update({bad:a[2],good:a[4],reason:a[3],k+'=':a[0]+'='})
 for key,value in [('survivorId','__'.join(a[4] for a in axes)),('generationRule',s['generation_rule']),('grammarBoundary',s['grammar_boundary'])]:
  literals[re.search(r'def '+key+r' : String := "([^"]+)"',template)[1]]=value
 literals[re.search(r'\n  "([^"]+)"\n\ndef generationRule',template)[1]]=s['exact_result']
 def token(m):
  t=m[0]
  if t.startswith('"'):
   v=json.loads(t)
   assert v in literals or v in ['__','; '],v
   return q(literals.get(v,v))
  for k,v in labels.items():
   if t in [k,k+'Name',k+'Criterion',k+'_rejected_rejected']:return v+t[len(k):]
   if t=='h'+k:return 'h'+v
  return t
 body=template.replace('import SFT.Physics.VacuumLocalDrive','import SFT.Historical.Vacuum').replace('SFT.Physics.VacuumLocalDriveEntryGrammar',namespace)
 body=re.sub(r'"(?:[^"\\]|\\.)*"|[A-Za-z_][A-Za-z_0-9]*',token,body)
 dest=P(namespace.replace('.','/')+'.lean')
 if dest.exists() and dest.read_text()!=body:raise ValueError('existing module differs '+str(dest))
 if not dest.exists():dest.write_text(body)
 print(dest)

def cv(x):
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,list):return '.array ['+','.join(map(cv,x))+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+cv(v)+')' for k,v in x.items())+']'
 raise ValueError(x)
def save(ns,body):
 p=P(ns.replace('.','/')+'.lean')
 if p.exists() and p.read_text()!=body:raise ValueError('existing module differs '+str(p))
 if not p.exists():p.write_text(body)
controls=P('SFT/Physics/VacuumLocalDriveEntryControls.lean').read_text()
evidence=P('SFT/Physics/VacuumLocalDriveEntryEvidence.lean').read_text()
def adapt(body,name,s):
 return body.replace('SFT.Physics.VacuumLocalDrive','SFT.'+name).replace('VacuumLocalDrive',name.split('.')[1]).replace('SFT-PHYS-VACUUM-LOCAL-RESONANT-DRIVE-083',s['id'])
for name,s in zip(names,specs):
 ns='SFT.'+name+'Entry'
 ws=ns+'Witnesses'
 code='import SFT.Historical.Vacuum\nimport SFT.Host.Text\nnamespace '+ws+'''
open HistoricalVacuum
def successful {α : Type} (test : α → Bool) : Except String α → Bool
 | .ok x => test x
 | .error _ => false

def sameNames : List String → List String → Bool
 | [],[] => true
 | a::as,b::bs => SFT.Host.Text.equal a b && sameNames as bs
 | _,_ => false

structure Witness where
 name : String
 statement : String
 passed : Bool

def splitOK (whole a b : SFT.Foundation.ExactPartCarrier.Part) :=
 whole.numerator*a.denominator*b.denominator ==
 (a.numerator*b.denominator+b.numerator*a.denominator)*whole.denominator

'''
 if s['tag']=='SPEC':
  for k,v in s['protocol'].items():
   if k in ['required_states','independent_ledgers','controls','stop_conditions']:
    code+='def '+k+' : List String := '+q(v)+'\n'
  code+='def status := '+q(s['protocol']['outcome_status'])+'\n'
  checks=['splitOK half lower sixth && splitOK upper half sixth','required_states.length == 9','independent_ledgers.length == 6','controls.length == 8 && controls.any (SFT.Host.Text.equal "Fold-recurrence-disabled")','stop_conditions.length == 7','SFT.Host.Text.equal status "unperformed-until-source-custodied-apparatus-data-are-attached"']
 elif s['tag']=='WORK_CYCLE':
  checks=['splitOK half lower sixth','successful (fun c => same c.recurrent upper) (cycle)','splitOK upper half sixth','successful (fun c => same c.final half && same c.first sixth && same c.second sixth) (cycle)','successful (fun t => t.outputs.length == 3 && t.outputs.all (fun w => same w.1 sixth && same w.2 sixth) && same t.vacuum half) (checked 3 false)']
 else:
  checks=['successful (fun t => same t.vacuum initial.vacuum && sameNames t.controller initial.controller) (run 1)','successful (fun c => same c.first sixth && same c.second sixth && trace.length == 5) (cycle)','successful (fun t => t.outputs.length != initial.outputs.length) (run 1)','successful (fun c => splitOK half lower sixth && same c.recurrent upper) (cycle)']
 assert len(checks)==len(s['witnesses'])
 for i,t in enumerate(checks):code+='def check'+str(i)+' : Bool := '+t+'\n'
 code+='def witnesses : List Witness := [\n '+',\n '.join('⟨'+q(w[0])+','+q(w[1])+',check'+str(i)+'⟩' for i,w in enumerate(s['witnesses']))+']\ntheorem allWitnessesPass : witnesses.all Witness.passed=true := rfl\nend '+ws+'\n'
 if 'Boundary' in name:
  code=code[:code.index('def sameNames')] + '''def sameNames (a b : List String) : Bool :=
 let bytes := fun (s : String) => s.toUTF8.data.toList.map UInt8.toNat
 a.map bytes == b.map bytes

''' + code[code.index('structure Witness'):]
 save(ws,code)
 c=adapt(controls,name,s).replace('survivor with carrier','survivor with axis'+s['axes'][0][0].capitalize())
 c=re.sub(r'def exclusions : List String := .*',lambda _:'def exclusions : List String := '+q(s['exclusions']),c)
 for k,key in [('result','exact_result'),('base','induction_base'),('successor','induction_step')]:
  c=re.sub(r'\("'+k+r'",\.text .*?\),\n',lambda _:'("'+k+'",.text '+q(s[key])+'),\n',c)
 save(ns+'Controls',c)
 t=adapt(evidence,name,s)
 axes=[dict(key=a[0],question=a[1],choices=[[a[2],a[3]],[a[4],a[5]]]) for a in s['axes']]
 coords=[]
 for a in s['axes']:
  f='axis'+a[0].capitalize()
  coords.append('.array [.text '+q(a[0])+',.text ('+f+'Name c.'+f+')]')
 for k,v in [('coordinates','.array ['+','.join(coords)+']'),('axes',cv(axes))]:
  t=re.sub(r'\("'+k+r'",.*\),\n',lambda _:'("'+k+'",'+v+'),\n',t)
 for k,v in [('title',s['title']),('branch',s['preregistration']['branch']),('statement',s['statement']),('dependencies',s['dependencies'])]:
  t=re.sub('  '+k+' := .*',lambda _:'  '+k+' := '+q(v),t)
 assert s['preregistration']['provenance_classes']==['forward_forcing']
 save(ns+'Evidence',t)
for name,s in zip(names,specs):
 branch,base=name.split('.')
 driver=P('VacuumEntryProgram2094.lean').read_text().replace('SFT.Physics','SFT.'+branch).replace('VacuumLocalDrive',base)
 P('historical-fidelity/'+base+'Program.lean').write_text(driver)
 stem='SFT.'+name+'Entry'
 audit=['import '+stem+'Evidence']
 for suffix in ['Grammar','Witnesses','Controls','Evidence']:
  ns=stem+suffix
  body=P(ns.replace('.','/')+'.lean').read_text()
  audit.extend('#print axioms '+ns+'.'+t for t in re.findall(r'^theorem (\w+)',body,re.M))
 P('historical-fidelity/'+base+'Audit.lean').write_text('\n'.join(audit)+'\n')
