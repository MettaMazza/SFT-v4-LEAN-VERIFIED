from pathlib import Path
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.tesla_resonance_family_law_v1 import bounded_round_trip,bounded_mode_period,complete_bounded_mode_prefix
cases=[['round',q,1]for q in range(1,65)]
for q in range(1,25):
 for n in range(1,25):cases += [['mode',q,n],['prefix',q,n]]
for op in ['round','mode','prefix']:
 for q,n in [(0,1),(-1,1),(True,1),(1,0),(1,-2),(1,True),(10**30,3)]:cases.append([op,q,n])
outputs=[]
for op,q,n in cases:
 try:outputs.append({'ok':{'round':lambda:bounded_round_trip(q),'mode':lambda:bounded_mode_period(q,n),'prefix':lambda:complete_bounded_mode_prefix(q,n)}[op]()})
 except Exception as e:outputs.append({'error':str(e)})
(w/'tesla2088_cases_input.json').write_text(json.dumps(cases));(w/'tesla2088_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original bounded recurrence outputs')
