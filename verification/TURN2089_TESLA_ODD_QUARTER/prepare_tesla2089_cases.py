from pathlib import Path
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.tesla_resonance_family_law_v1 import positive_predecessor,odd_quarter_count,quarter_boundary_roles
cases=[[op,n]for op in ['predecessor','odd','roles']for n in list(range(-3,257))+[True,False]];outputs=[]
for op,n in cases:
 try:outputs.append({'ok':{'predecessor':positive_predecessor,'odd':odd_quarter_count,'roles':quarter_boundary_roles}[op](n)})
 except Exception as e:outputs.append({'error':str(e)})
(w/'tesla2089_cases_input.json').write_text(json.dumps(cases));(w/'tesla2089_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original predecessor/odd-quarter/role outcomes')
