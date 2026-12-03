from pathlib import Path
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import degradation_balance
from sft.engine.exact import PositiveCount
from sft.claim_evidence import EMPTY_ONE
cases=[]
for n in range(4):
 for fs in itertools.product(range(1,4),repeat=n):
  for initial in range(1,10):
   for released in [None,1,2,3]:cases.append([initial,list(fs),released])
cases += [[5,[2,3],None],[6,[2,3],1],[10**30,[10**30-1],1]]
outputs=[]
for initial,fs,released in cases:
 try:outputs.append({'ok':degradation_balance(PositiveCount(initial),tuple(PositiveCount(n)for n in fs),EMPTY_ONE if released is None else PositiveCount(released))})
 except Exception as e:outputs.append({'error':str(e)})
(w/'polymer2086_cases_input.json').write_text(json.dumps(cases));(w/'polymer2086_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'source outcomes')
