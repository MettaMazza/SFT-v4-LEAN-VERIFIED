from pathlib import Path
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import step_growth_chain_count
from sft.engine.exact import PositiveCount
from sft.claim_evidence import EMPTY_ONE
cases=[[n,b]for n in range(1,65)for b in range(71)]+[[10**30,10**30-1],[10**30,10**30],[10**30,10**30+1]];out=[]
for n,b in cases:
 try:out.append({'count':step_growth_chain_count(PositiveCount(n),EMPTY_ONE if b==0 else PositiveCount(b)).value})
 except Exception as e:out.append({'error':str(e)})
(w/'polymer2080_cases_input.json').write_text(json.dumps(cases));(w/'polymer2080_cases_expected.json').write_text(json.dumps(out));print(len(cases),'original accepted-domain cases')
