from pathlib import Path
from fractions import Fraction
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.new_sector_complete_family_law_v1 import smithion_search_signatures
cases=list(range(-100,101))+[False,True]
def enc(x):
 if isinstance(x,Fraction):return [x.numerator,x.denominator]
 if isinstance(x,dict):return {k:enc(v)for k,v in x.items()}
 if isinstance(x,tuple):return [enc(v)for v in x]
 return x
out=[enc(smithion_search_signatures())]
(w/'sector2108_cases_expected.json').write_text(json.dumps(out));print('Original two-sector seven-field signatures prepared')
