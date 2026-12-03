from pathlib import Path
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import phase_transition_trace
from sft.engine.exact import HeldLabel,PositiveCount
labels=[['phase','a'],['phase','b'],['other','a']];cases=[[]]
for n in range(1,5):
 for counts in itertools.combinations_with_replacement(range(1,4),n):
  for phases in itertools.product(labels,repeat=n):cases.append([[c,*p]for c,p in zip(counts,phases)])
cases += [[[3,'phase','a'],[1,'phase','b']],[[1,'phase','a'],[3,'phase','b'],[2,'phase','a']],[[1,'phase','a'],[2,'phase','b'],[3,'phase','b']],[[10**30,'phase','a'],[10**30+1,'phase','b']]]
outputs=[]
for rows in cases:
 try: outputs.append({'ok':phase_transition_trace(tuple((PositiveCount(n),HeldLabel(f,p))for n,f,p in rows))})
 except Exception as e:outputs.append({'error':str(e)})
(w/'polymer2085_cases_input.json').write_text(json.dumps(cases));(w/'polymer2085_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original ordered-state outputs')
