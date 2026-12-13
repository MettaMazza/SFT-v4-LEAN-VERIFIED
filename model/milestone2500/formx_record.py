"""Record only new, compiled entries; keep the released 1,750 package immutable."""
from pathlib import Path
from datetime import datetime, timezone
import json,hashlib,sys
from compile_new import module
root=Path.cwd()
dest=Path('milestone2500')
review=dest/'review'
read=lambda p:json.loads(Path(p).read_bytes())
def write(p,x):
 p=Path(p); tmp=p.with_suffix('.new');tmp.write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n');tmp.replace(p)
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
import ast
laws=Path("milestone1500/pinned/sft/computation/formx_001_022_laws_v1.py")
tree=ast.parse(laws.read_text())
observations=next(x.value for x in tree.body if isinstance(x,ast.Assign) and isinstance(x.targets[0],ast.Name) and x.targets[0].id=="OBS")
statements=[v.elts[0].value.capitalize()+". The registered finite computation is\n\n"+ast.unparse(v.elts[1]) for v in observations.values]
for i in range(2251,2259):
 n=i-2236;s=read(review/f'{i}-source.json');cid=s['id'];line=read(review/f'{i}-lineage.json')['entry']
 folder=Path('milestone1500/pinned');c=read(folder/s['certificate']);reg=read(folder/'claims'/cid/'registration.json');obs=read(folder/'claims'/cid/'empirical_validation.json')
 assert cid==line['claim'] and reg['dependencies']==line['dependencies']
 tag=f'FormalComputation{n:03}';wrapper=tag+'Native'; stem='SFT.MathematicsTranslation.'
 src=Path('SFT/MathematicsTranslation')/(wrapper+'.lean')
 text=f"""import {stem}{tag}Execution
namespace SFT.MathematicsTranslation.{wrapper}

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  FormalMachineExecution.beginExecution decode {tag}Execution.specification
    {tag}Execution.binding files host implementation authority
    ⟨"sft-classical-computation-formx-001-022-independent-python/1", "{c['independent_implementation_hash']}"⟩

end SFT.MathematicsTranslation.{wrapper}
"""
 if i==2237:text=text.replace("  FormalMachineExecution.beginExecution","  FormalConfigExecution.beginExecution")
 if src.exists():assert src.read_text()==text
 else:src.write_text(text)
 for name in [f'Binding{i}',tag,tag+'Execution',wrapper]:
  module(stem+name)
 state=read('CONTINUATION_STATE.json')
 if state['translation_cursor']['next_position']>i:continue
 assert state['translation_cursor']['next_position']==i
 refs={};mods=[]
 for name in ['GeneratedLaw','ProductLaws','GeneratedEvidence','ExtendedAssembly','FormalKernel',*(['FormalConfigIndependent','FormalConfigExecution'] if n==1 else []),*(['FormalRewriteClosure'] if n in (11,12) else []),'FormalComputationReconstruction','FormalComputationObservations','FormalComputationCommon','FormalComputationExternal','FormalComputationIndependent','SourceAssembly','FiniteProductCensus','FormalLambdaSubstitution','FormalMachineOperations','FormalMachineWitnesses','FormalMachineIndependent','FormalMachineExecution',f'Binding{i}',tag,tag+'Execution',wrapper]:
  p=Path('milestone1500/checks')/(name+'.json');j=read(p);assert j['exit']==0 and j['spec']['source']==sha(j['spec']['src']);mods.append(j['spec']['src']);refs[str(p)]=sha(p)
 sec=i+261
 from manuscript import append_entry
 append_entry(i,mods)
 nxt=read('historical-fidelity/assembly/dependency-order.json')['plan'][i+1-1487]['id']
 receipt=dest/f'{i}.json';write(receipt,dict(position=i,claim=cid,compiled=refs,manifest=str(review/f'{i}-runtime.json'),section=sec,next=nxt,scope='Compiled translation with retained empirical evidence.'))
 cov=read('COVERAGE.json');r=next(r for r in cov['claims'] if r['claim_id']==cid);assert r['lean_status'] in ('pending','compiled')
 r.update(lean_status='compiled',lean_modules=mods,translation_position=i,translation_evidence=str(receipt))
 statuses=[r['lean_status'] for r in cov['claims']];cov['summary'].update(compiled_translation_only=statuses.count('compiled'),pending=statuses.count('pending'),translated_entries=i,translation_through_position=i);cov['updated_at']=datetime.now(timezone.utc).isoformat();write('COVERAGE.json',cov)
 state['translation_cursor']=dict(position=i,completed=cid,next=nxt,next_position=i+1,next_milestone=2500,receipt=str(receipt));write('CONTINUATION_STATE.json',state)
 with open('TIMELINE.txt','a') as f:f.write('\n'+datetime.now(timezone.utc).isoformat()+f' Compiled translation {i}, {cid}; manuscript section {sec}, source lineage and retained receipts linked. Next {nxt}.\n')
 print('Recorded',i,flush=True)
