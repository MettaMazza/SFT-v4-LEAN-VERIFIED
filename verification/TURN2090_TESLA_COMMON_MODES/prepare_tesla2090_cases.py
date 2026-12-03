from pathlib import Path
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.tesla_resonance_family_law_v1 import orientation_inventory,common_recurrence_word
cases=[[op,n]for op in ['inventory','word']for n in list(range(-3,257))+[True,False]];outputs=[]
for op,n in cases:
 try:outputs.append({'ok':{'inventory':orientation_inventory,'word':common_recurrence_word}[op](n)})
 except Exception as e:outputs.append({'error':str(e)})
(w/'tesla2090_cases_input.json').write_text(json.dumps(cases));(w/'tesla2090_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original orientation/recurrence outcomes')
