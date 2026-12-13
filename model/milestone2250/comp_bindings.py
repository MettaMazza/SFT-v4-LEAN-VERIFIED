from pin import *
import re
review=root/'milestone2250/review'
out=root/'SFT/MathematicsTranslation'
census='census/claims.json'
raw(census)
for n in range(2057,2071):
 dest=review/f'{n}-runtime.json'
 if dest.exists():continue
 x=read(review/f'{n}-source.json')
 ids=by[x['id']]['v3_registration']['dependencies']
 paths=[m['path'] for m in x['manifest']]
 extra=[census,x['validator']]
 for cid in ids:
  folder='claims/'+cid+'/'
  extra.extend(sorted(p for p in tree if p.startswith(folder+'certificate') and p.endswith('.json') and '/' not in p[len(folder):]))
 extra=list(dict.fromkeys(p for p in extra if p not in paths))
 for p in extra:raw(p)
 base='sft/information_science/'+x['base']+'_'
 fixed=[next(p for p in paths if p.startswith(base+kind+'_')) for kind in ('laws','external','execution')]
 args=fixed+[x['constants']['REGISTRY'],x['constants']['VECTOR'],x['execution'],x['validator'],sha(raw(x['validator'])),identity(x['manifest'])]
 lean='import SFT.MathematicsTranslation.SourceAssembly\nnamespace SFT.MathematicsTranslation\n'
 lean+=f'def binding{n} : SourceAssembly.Binding := ⟨'+',\n  '.join(json.dumps(a) for a in args)+'⟩\nend SFT.MathematicsTranslation\n'
 module=out/f'Binding{n}.lean'
 if module.exists():assert module.read_text()==lean
 else:module.write_text(lean)
 dest.write_text(dump(dict(id=x['id'],manifest=x['manifest'],runtime_paths=extra,validator_hash=args[-2],manifest_hash=args[-1])))
 print(n,flush=True)
