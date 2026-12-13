"""Emit the two registered route grammars, keeping their original choice order and reasons."""
import ast
import json
from pathlib import Path
rows=[]
for stem,name in [('derivation_v1','reconstruction'),('source_validity_v2','sourceValidity')]:
    src=Path('milestone1500/pinned/sft/openai_2026')/(stem+'.py')
    body=ast.parse(src.read_bytes()).body
    ds=next(ast.literal_eval(s.value) for s in body if isinstance(s,ast.AnnAssign) and s.target.id=='ROUTE_DIMENSIONS')
    rules=next(sorted(ast.literal_eval(s.value.args[0])) for s in body if isinstance(s,ast.Assign) and s.targets[0].id=='ALLOWED_RULES')
    entries=[]
    q=lambda s:json.dumps(s,ensure_ascii=False)
    for d in ds:
        choices=', '.join('⟨'+q(k)+','+str(b).lower()+','+q(r)+'⟩' for k,b,r in d['choices'])
        entries.append('  ⟨'+q(d['key'])+',"",['+choices+']⟩')
    rows.extend(['def '+name+'Rules : List String := '+q(rules),
                 'def '+name+' : List Dimension := [\n'+',\n'.join(entries)+']'])
p=Path('SFT/MathematicsTranslation/ObligationRoutes.lean')
s='import SFT.MathematicsTranslation.ProductLaws\nnamespace SFT.MathematicsTranslation.ObligationRoutes\n'+'\n'.join(rows)+'\nend SFT.MathematicsTranslation.ObligationRoutes\n'
if not p.exists() or p.read_text()!=s:
    assert not Path('milestone1500/checks/ObligationRoutes.json').exists()
    p.write_text(s)
