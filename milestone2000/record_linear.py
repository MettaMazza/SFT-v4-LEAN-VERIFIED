"""Record only new, compiled entries; keep the released 1,750 package immutable."""
from pathlib import Path
from datetime import datetime, timezone
import json,hashlib,sys
from compile_new import module
root=Path.cwd()
dest=Path('milestone2000')
review=dest/'review'
read=lambda p:json.loads(Path(p).read_bytes())
def write(p,x):
 p=Path(p); tmp=p.with_suffix('.new');tmp.write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n');tmp.replace(p)
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
statements=[
 'For the ordered frame ((1,0),(1,1)), coefficient reconstruction, uniqueness and the precise natural-coordinate image are proved above.',
 'The zip pairs are (1,3) and (2,1). Their products sum to 3+2=5; the nonnegative coordinate gaps are 2 and 1, whose squares sum to 5. The two computations retain the common zip extent. The comparison uses squared separation directly.',
 'For the matrix with rows (2,1),(1,2), multiplying (1,1) gives (3,3). Its first column plus (0,1) and its second column plus (1,0) both give (2,2). This expresses the distinction mode of weight one using only held and opposed coordinates.',
 'At 8/5 the square is 64/25, below 65/25. At 13/8 the square is 169/64, above 168/64. Both inequalities use exact rationals and certify the registered bracket. The finite observation tests these endpoints.',
 'The two left coordinates are traversed in order. For each one, multiplying it by the three right coordinates yields respectively (3,4,5) and (6,8,10). Two rows of three cells retain six index pairs.',
 'For the tensor of shape (2,2,2), each retained pair (i,j) receives the sum over its two final-index components. The first row sums (3,3) and (4,4); the second sums (5,5) and (6,6). The independent witness sums each complete final list.',
 'The primary witness enumerates the single two-element combination of two positions and the three two-element combinations of three positions. The independent witness enumerates four ordered pairs of two positions and distinguishes the diagonal tuple from the off-diagonal tuple. The held and absence labels are in the released observation.',
 'The two diagonal coordinate projectors separately square to themselves. The independent witness also computes every entry of twice the first projector plus the second, recovering the diagonal operator with entries two and one.'
]
for i in range(1751,1759):
 n=i-1744;s=read(review/f'{i}-source.json');cid=s['id'];line=read(review/f'{i}-lineage.json')['entry']
 folder=Path('milestone1500/pinned');c=read(folder/s['certificate']);reg=read(folder/'claims'/cid/'registration.json');obs=read(folder/'claims'/cid/'empirical_validation.json')
 assert cid==line['claim'] and reg['dependencies']==line['dependencies']
 tag=f'Linear{n:03}';wrapper=tag+'Native'; stem='SFT.MathematicsTranslation.'
 src=Path('SFT/MathematicsTranslation')/(wrapper+'.lean')
 text=f"""import {stem}{tag}Execution
namespace SFT.MathematicsTranslation.{wrapper}

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  LinearRemainingExecution.beginExecution decode {tag}Execution.specification
    {tag}Execution.binding files host implementation authority
    ⟨"sft-mathematics-linear-001-014-independent-python/1", "{c['independent_implementation_hash']}"⟩

end SFT.MathematicsTranslation.{wrapper}
"""
 if src.exists():assert src.read_text()==text
 else:src.write_text(text)
 for name in [f'Binding{i}',tag,tag+'Execution',wrapper]:
  module(stem+name)
 state=read('CONTINUATION_STATE.json')
 if state['translation_cursor']['next_position']>i:continue
 assert state['translation_cursor']['next_position']==i
 refs={};mods=[]
 for name in ['GeneratedLaw','ProductLaws','GeneratedEvidence','LinearOperations','LinearCommon','LinearExternal','LinearIndependent','SourceAssembly','LinearBasisDimension','LinearRemaining','LinearRemainingIndependent','LinearRemainingExecution',f'Binding{i}',tag,tag+'Execution',wrapper]:
  p=Path('milestone1500/checks')/(name+'.json');j=read(p);assert j['exit']==0 and j['spec']['source']==sha(j['spec']['src']);mods.append(j['spec']['src']);refs[str(p)]=sha(p)
 sec=i+261
 from manuscript import append_entry
 append_entry(i,mods)
 nxt=read('historical-fidelity/assembly/dependency-order.json')['plan'][i+1-1487]['id']
 receipt=dest/f'{i}.json';write(receipt,dict(position=i,claim=cid,compiled=refs,manifest=str(review/f'{i}-runtime.json'),section=sec,next=nxt,scope='Compiled translation with retained empirical evidence.'))
 cov=read('COVERAGE.json');r=next(r for r in cov['claims'] if r['claim_id']==cid);assert r['lean_status'] in ('pending','compiled')
 r.update(lean_status='compiled',lean_modules=mods,translation_position=i,translation_evidence=str(receipt))
 statuses=[r['lean_status'] for r in cov['claims']];cov['summary'].update(compiled_translation_only=statuses.count('compiled'),pending=statuses.count('pending'),translated_entries=i,translation_through_position=i);cov['updated_at']=datetime.now(timezone.utc).isoformat();write('COVERAGE.json',cov)
 state['translation_cursor']=dict(position=i,completed=cid,next=nxt,next_position=i+1,next_milestone=2000,receipt=str(receipt));write('CONTINUATION_STATE.json',state)
 with open('TIMELINE.txt','a') as f:f.write('\n'+datetime.now(timezone.utc).isoformat()+f' Compiled translation {i}, {cid}; manuscript section {sec}, source lineage and retained receipts linked. Next {nxt}.\n')
 print('Recorded',i,flush=True)
