from pathlib import Path
from fractions import Fraction
import sys,itertools,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import PolymerPopulation
from sft.engine.exact import PositiveCount
masses=[[-1,1],[0,1],[1,1],[1,2],[2,4],[2,1],[5,1],[7,3]]
rows=[[m,n]for m,n in itertools.product(masses,[1,2,3])]
cases=[[]]+[[r]for r in rows]+[[a,b]for a,b in itertools.product(rows,rows)]+[[[[2,1],3],[[5,1],2]]]
out=[]
for rs in cases:
 try:
  p=PolymerPopulation(tuple((Fraction(*m),PositiveCount(n))for m,n in rs));q=p.mass_average();out.append({'ok':[p.chain_count.value,q.numerator,q.denominator]})
 except Exception as e:out.append({'error':str(e)})
(w/'polymer2077_cases_input.json').write_text(json.dumps(cases));(w/'polymer2077_cases_expected.json').write_text(json.dumps(out));print('Generated',len(cases),'source constructor/count/average outcomes')
r=w/'turn1064_recovery';s=(r/'PolymerProgram2075.lean').read_text();s=s[:s.index('def runRow')].replace('SFT.Chemistry.DegreeOfPolymerization','SFT.Chemistry.PolymerMassAverage')
s+='''open SFT.Chemistry.PolymerNumberAverage
def runRow (j : Lean.Json) : Except String Lean.Json := do
 let raw ← j.getArr?
 let rows ← raw.toList.mapM fun r=>do
  let a ← r.getArr?
  let m ← scalarInput a[0]!
  let n ← a[1]!.getNat?
  if h:0<n then pure (m,(⟨n,h⟩ : Count)) else throw "invalid input count"
 return match makePopulation rows with
 | .error e => Lean.Json.mkObj [("error",Lean.toJson e)]
 | .ok p => let q:=massAverage p
            Lean.Json.mkObj [("ok",Lean.toJson [(chainCount p).value,q.numerator,q.denominator])]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2077_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let outputs ← IO.ofExcept (rows.toList.mapM runRow)
 IO.println (Lean.Json.compress (Lean.toJson outputs))
''';(r/'PolymerProgram2077.lean').write_text(s)
s=(w/'run_polymer2075_cases.py').read_text().replace('2075','2077').replace('DegreeOfPolymerization.lean','PolymerMassAverage.lean');(w/'run_polymer2077_cases.py').write_text(s)
