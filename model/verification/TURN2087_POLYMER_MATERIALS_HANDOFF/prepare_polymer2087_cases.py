from pathlib import Path
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import chemistry_materials_handoff
records=[list(x)for n in range(4)for x in itertools.product(['architecture',0,None],repeat=n)]+[[{'phase':'held'}],[[1,2],False],['architecture','phase'],['strength','strain']]
cases=list(itertools.product(records,records));outputs=[]
for c,b in cases:
 try:
  label,a,z=chemistry_materials_handoff(tuple(c),tuple(b));outputs.append({'ok':[[label.family,label.label],a,z]})
 except Exception as e:outputs.append({'error':str(e)})
(w/'polymer2087_cases_input.json').write_text(json.dumps(cases));(w/'polymer2087_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original paired-record outcomes')
