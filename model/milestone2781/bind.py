"""Bind each certificate-selected source and trace its earlier dependency paths once."""
from pin import *
from collections import deque
from pathlib import Path
import re
review=root/'milestone2781/review'
plan=read('historical-fidelity/assembly/dependency-order.json')['plan'][1014:]
earlier=read('historical-fidelity/assembly/earlier-links.json')['entries']
labels='record:DataRecords source:FiniteSources measure:InformationMeasures signal:SignalSamples comp:CompressionForms chan:ChannelForms noise:NoiseForms code:CodingForms rel:RelationalSupport coarse:CoarseObservation retr:RetrievalForms infer:InferenceForms priv:PrivacyForms therm:ThermalRecords corr:QuantumRecords sem:SemanticRecords valid:InformationValidation hand:InformationHandoff formx:FormalComputation'.split()
names=dict(s.split(':') for s in 'cblx:ComputabilityForms cplxx:ComplexityForms algx:AlgorithmForms semx:ComputationSemantics distx:DistributedForms secx:SecurityForms learnx:LearningForms scix:ScientificForms valid:ComputationValidation hand:ComputationHandoff revx:ReversibleQuantumForms'.split())
names.update(qstatex='QuantumStateForms',gatex='QuantumGateForms',qalgx='QuantumAlgorithmForms',qcplxx='QuantumComplexityForms',qcommx='QuantumCommunicationForms',qcodex='QuantumCodeForms',qsimx='QuantumSimulationForms',qlearnx='QuantumLearningForms',qlimitx='QuantumLimitForms',valid='QuantumValidationForms',hand='QuantumHandoffForms')
entries=[];icases=[]
def make(p,s):
 if p.exists():assert p.read_text()==s,p
 else:p.write_text(s)
inventory_cache={}
import sys
start,end=map(int,sys.argv[1:])
for row in plan:
 if not start<=row['position']<=end:continue
 n=row['position'];cid=row['id'];cfg=read(review/f'{n}-source.json');assert cid==cfg['id'];base=cfg['base'];short=base.split('_')[0];tag=names[short];family=next(m['path'].split('/')[1] for m in cfg['manifest'] if '_laws_v' in m['path'])
 deps=by[cid]['v3_registration']['dependencies'];parents={};todo=deque([cid])
 while todo:
  k=todo.popleft()
  for y in by[k]['v3_registration']['dependencies']:
   if y!=cid and y not in parents:parents[y]=k;todo.append(y)
 ancestors=set(parents)|{cid};links=[]
 for key,e in earlier.items():
  targets=set(e['observation_links'])
  for b in e['branch_links']:targets.update(b.get('claims') or [])
  hit=sorted(targets&ancestors)
  if hit:links.append(dict(source=key,source_hash=e['source_hash'],direct=cid in hit,targets=hit))
 entry=dict(position=n,claim=cid,dependencies=deps,module=f'SFT.MathematicsTranslation.{tag}{cid[-3:]}Execution',source=cfg['execution'],certificate=cfg['certificate'],validator=cfg['validator'],direct=[l['source'] for l in links if l['direct']],inherited={v:sum(l['source'].startswith(v+' ') and not l['direct'] for l in links) for v in ['V1','V2']})
 lp=review/f'{n}-lineage.json';line=dict(entry=entry,links=links,dependency_parent=parents)
 if lp.exists():assert read(lp)==line
 else:lp.write_text(dump(line))
 paths=[m['path'] for m in cfg['manifest']];extra=['census/claims.json',cfg['validator']]
 for dep in deps:
  pref='claims/'+dep+'/'
  extra+=sorted(p for p in tree if p.startswith(pref+'certificate') and p.endswith('.json') and '/' not in p[len(pref):])
 extra=list(dict.fromkeys(p for p in extra if p not in paths))
 for p in extra:
  if p not in inventory_cache:inventory_cache[p]=sha(raw(p))
 fixed=[next(p for p in paths if p.startswith('sft/'+family+'/'+base+'_'+kind+'_')) for kind in ('laws','external','execution')]
 args=fixed+[cfg['constants']['REGISTRY'],cfg['constants']['VECTOR'],cfg['execution'],cfg['validator'],inventory_cache.get(cfg['validator']) or sha(raw(cfg['validator'])),identity(cfg['manifest'])]
 binding='import SFT.MathematicsTranslation.SourceAssembly\nnamespace SFT.MathematicsTranslation\n'+f'def binding{n} : SourceAssembly.Binding := ⟨'+',\n  '.join(json.dumps(a) for a in args)+'⟩\nend SFT.MathematicsTranslation\n'
 make(root/f'SFT/MathematicsTranslation/Binding{n}.lean',binding)
 inventory=[dict(path=p,content_hash=inventory_cache[p]) for p in extra];runtime=dict(id=cid,manifest=cfg['manifest'],runtime_paths=extra,validator_hash=args[-2],manifest_hash=args[-1],runtime_inventory=inventory)
 rp=review/f'{n}-runtime.json'
 if rp.exists():
  old=read(rp);assert all(runtime[k]==v for k,v in old.items())
 if not rp.exists() or 'runtime_inventory' not in read(rp):rp.write_text(dump(runtime))
 entries.append(entry)
 vals=['source',cid[-3:],cfg['execution'],identity(inventory),identity(extra)]
 icases.append(' | '+json.dumps(cid)+' => pure ⟨'+','.join(map(json.dumps,vals))+'⟩')
make(review/f'order-{start}-{end}.json',dump(dict(entries=entries)))
make(review/f'inventory-{start}-{end}.txt','\n'.join(icases)+'\n')
print(len(entries),'certificate-selected source manifests, bindings, inventories and earlier lineages')
