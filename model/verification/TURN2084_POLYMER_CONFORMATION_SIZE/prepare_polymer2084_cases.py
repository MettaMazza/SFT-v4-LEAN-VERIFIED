from pathlib import Path
from fractions import Fraction
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import squared_radius_of_gyration
values=[Fraction(-2),Fraction(-1,2),Fraction(0),Fraction(1,3),Fraction(1),Fraction(3)]
cases=[[],[[]],[[],[]],[[Fraction(1)],[]],[[Fraction(1)],[Fraction(2),Fraction(3)]]]
for rank,count in [(1,1),(1,2),(1,3),(1,4),(2,2),(3,2)]:
 for word in itertools.product(values if rank*count<=4 else values[2:5],repeat=rank*count):
  cases.append([list(word[i*rank:(i+1)*rank]) for i in range(count)])
cases += [[[Fraction(1)],[Fraction(3)]],[[Fraction(10**30,7)],[Fraction(-10**30,13)]]]
out=[]
for pts in cases:
 try:
  r=squared_radius_of_gyration(tuple(tuple(p)for p in pts));out.append({'ok':[r.numerator,r.denominator]})
 except Exception as e:out.append({'error':str(e)})
(w/'polymer2084_cases_input.json').write_text(json.dumps([[[[x.numerator,x.denominator]for x in p]for p in pts]for pts in cases]))
(w/'polymer2084_cases_expected.json').write_text(json.dumps(out))
print(len(cases),'source outcomes')
