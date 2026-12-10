"""Copy declarative labels only. Never import, compile or run V3."""
import ast,json,subprocess,os
from pathlib import Path as P
root=P(__file__).resolve().parent
def assigned(tree,name):
 return next(n.value for n in tree.body if isinstance(n,ast.Assign) and n.targets[0].id==name)
def returned(tree,name):
 return next(n.value for f in tree.body if isinstance(f,ast.FunctionDef) and f.name==name for n in f.body if isinstance(n,ast.Return))
lit=ast.literal_eval
def extract(work,raw,present):
 def source(path):return ast.parse(raw(path))
 physics=source('sft/physics/vacuum_recurrence_work_cycle_law_v1.py')
 eng=source('sft/engineering/vacuum_recurrence_cycle_protocol_v1.py')
 common=source('sft/engineering/novel_translation_laws_v1.py')
 specs=[]
 for tag,tree in [('WORK_CYCLE',physics),('BOUNDARY',physics),('SPEC',eng)]:
  fields={n.arg:n.value for n in assigned(tree,tag).keywords}
  k=lit(assigned(tree,fields['claim_id'].id))
  binding=work[k]
  axes=fields['axes'];params={}
  if isinstance(axes,ast.Call):
   params=dict(zip(['relation','reason'],map(lit,axes.args)))
   axes=returned(common if tree==eng else physics,axes.func.id)
  labels=[[params[n.id] if isinstance(n,ast.Name) else lit(n) for n in a.args] for a in axes.elts]
  assert len(labels)==8 and all(len(a)==6 for a in labels)
  data={f:lit(fields[f]) for f in ['title','statement','grammar_boundary','exact_result','induction_base','induction_step']}
  rule=fields['generation_rule']
  data['generation_rule']=lit(rule) if isinstance(rule,ast.Constant) else ''.join(k if isinstance(n,ast.FormattedValue) else n.value for n in rule.values)
  data['exclusions']=lit(assigned(tree,'EXCLUSIONS') if tree==physics else fields['exclusions'])
  data['witnesses']=[[lit(n) for n in w.args[:2]] for w in fields['witnesses'].elts]
  data.update(tag=tag,id=k,axes=labels,dependencies=binding['dependencies'],source=binding['source_hash'])
  if tree==eng:data['protocol']=lit(returned(tree,'protocol_record'))
  specs.append(data)
 # The independent validator has its own declared domains and dependency list.
 # Read only those literals, separately from the primary spec axes.
 for s in specs:
  k=s['id'];eng=s['tag']=='SPEC';b=work[k]
  tree=source(b['validator'])
  fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in ['surface','candidate_surface'])
  domains=[n.value for n in ast.walk(fn) if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name) and n.targets[0].id=='domains']
  idx=1 if s['tag']=='BOUNDARY' else 0
  if eng:
   relation=lit(assigned(tree,'RELATION'));deps=lit(assigned(tree,'DEPENDENCIES'))
   assert lit(assigned(tree,'CLAIM_ID'))==k
   reconstruction=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='reconstruct')
   lean=(root/'VacuumValidation.lean').read_text().split('def protocol : Bool :=',1)[1].split('def expected',1)[0]
   for field in ('states','ledgers','controls','stops'):
    values=json.loads(lean.split('let '+field+' := ',1)[1].splitlines()[0])
    assert values==list(lit(assigned(reconstruction,field))),field
  else:
   relation=lit(assigned(tree,'RELATIONS').values[idx]);deps=[lit(assigned(tree,n.id)) if isinstance(n,ast.Name) else lit(n) for n in assigned(tree,'DEPENDENCIES').values[idx].elts]
   assert lit(assigned(tree,['WORK','BOUNDARY'][idx]))==k
  assert list(deps)==s['dependencies']
  s['validator_domains']=[[lit(n) if isinstance(n,ast.Constant) else relation for n in t.elts] for t in domains[idx].elts]
  s['implementation']=b['validator_hash']
  s['preregistration']=json.loads(raw('claims/'+k+'/preregistration.json'))
  required={'claims/'+d+'/'+f+'.json' for d in deps for f in ('registration','certificate')}
  s['dependency_files_present']=present(required)
 return specs

if __name__=='__main__':
 p=json.loads((root/'provenance.json').read_text())
 repo=root.parents[1]/'ernos-labs-sft-platform'
 def raw(path):
  return subprocess.check_output(['git','-C',repo,'show',p['commit']+':'+path],stderr=subprocess.DEVNULL)
 def present(required):
  listing=subprocess.check_output(['git','-C',repo,'ls-tree','-z',p['commit'],'--',*sorted(required)])
  files=set()
  for entry in listing.split(b'\0'):
   if not entry:continue
   meta,path=entry.split(b'\t',1)
   if meta.split()[0] in (b'100644',b'100755'):files.add(path.decode())
  return files==required
 specs=extract(p['work'],raw,present)
 output=root/'vocabulary.json'
 data=json.dumps(specs,indent=2)+'\n'
 if not output.exists() or output.read_text()!=data:
  temporary=output.with_suffix('.'+str(os.getpid())+'.tmp')
  temporary.write_text(data)
  temporary.replace(output)
