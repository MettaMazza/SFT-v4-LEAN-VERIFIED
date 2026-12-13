from pathlib import Path
from fractions import Fraction as F
import json,sys
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.engineering;sft.engineering.__path__=[str((w/'pinned1312/sft/engineering').resolve())]+list(sft.engineering.__path__)
from sft.engineering.novel_translation_laws_v1 import exact_ledger
cases=[(F(1,2),(F(1,3),F(1,6))),(F(1,2),(F(1,6),F(1,3))),(F(2),(F(1),F(1))),(F(1),(F(1),)),(F(7,3),(F(1),F(4,3))),(F(1,2),()),(F(0),(F(1),)),(F(-1),(F(1),)),(1,(F(1),)),(True,(F(1),)),(None,(F(1),)),('1',(F(1),)),(F(1),(1,)),(F(1),(True,)),(F(1),(None,)),(F(1),(F(0),F(1))),(F(1),(F(-1),F(2))),(F(1),(F(1,3),F(1,3))),(F(1),(F(1,3),F(1,3),F(1,3))),(F(3,2),(F(1,2),F(1,2),F(1,2))),(F(5),(F(2),F(3))),(F(1,10**8),(F(1,2*10**8),F(1,2*10**8)))]
def lean(x):return f'(.fraction (⟨{x.numerator},{x.denominator},by decide,by decide⟩ : Rat))'if isinstance(x,F)else '.nonFraction'
exprs=['SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger '+lean(x)+' ['+','.join(map(lean,xs))+']'for x,xs in cases]
p=r/'BeatProtocolEntryProgram2144.lean';s=p.read_text();s=s.replace('  let sourceHash :=', '  if args.headD "" == "ledger-cases" then\n    IO.println (render (.array (['+','.join(exprs)+'].map Value.boolean)))\n    return\n  let sourceHash :=');p.write_text(s)
(w/'beatprotocol2144_ledger_cases.json').write_text(json.dumps([exact_ledger(x,xs)for x,xs in cases],indent=2)+'\n')
p=w/'run_beatprotocol2144_checks.py';s=p.read_text()+'''\ncaseOut=w/'beatprotocol2144_ledger_cases_output.json'
with caseOut.open('w')as f,(w/'beatprotocol2144_ledger_cases_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'ledger-cases'],stdout=f,stderr=log,check=True)
a=json.loads(caseOut.read_text());assert a==json.load(open(w/'beatprotocol2144_ledger_cases.json'))
(w/'beatprotocol2144_ledger_cases_report.json').write_text(json.dumps(dict(status='PASS',cases=len(a),source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/EngineeringTranslation/PositiveProtocolLedger.lean').read_bytes()).hexdigest(),comparison='Original exact_ledger: positive fractions, above-One fractions, singleton/three-carrier sums, empty, zero, negative, integer, Boolean and nonfraction guards.'),indent=2)+'\\n');print('PASS',len(a),'exact ledger cases')
''';p.write_text(s)
print('Prepared',len(cases),'source ledger guard and sum cases')
