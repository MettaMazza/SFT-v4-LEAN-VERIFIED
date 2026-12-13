from pathlib import Path
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import labelled_composition
from sft.engine.exact import HeldLabel
cases=[[['polymer-monomer',x]for x in word]for n in range(1,8)for word in itertools.product(['a','b','c'],repeat=n)]
cases += [[],[['other','a']],[['polymer-monomer','a'],['other','b']],[['polymer-monomer','α'],['polymer-monomer','β'],['polymer-monomer','α']],[['polymer-monomer','a '],['polymer-monomer','a']],[['polymer-monomer','']], [['','a']]]
outputs=[]
for case in cases:
 try:outputs.append({'composition':[[k,v.numerator,v.denominator]for k,v in labelled_composition(tuple(HeldLabel(f,n)for f,n in case))]})
 except Exception as e:outputs.append({'error':str(e)})
(w/'polymer2081_cases_input.json').write_text(json.dumps(cases,ensure_ascii=False));(w/'polymer2081_cases_expected.json').write_text(json.dumps(outputs,ensure_ascii=False));print(len(cases),'source cases')
