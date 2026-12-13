"""Exercise the remaining two AIX, twelve validity and final One entry points."""
import json, time
from pathlib import Path
from full_build import store
from paranoid import guarded,lean,digest

run=Path(__file__).resolve().parent
pin=Path('milestone1500/pinned')
review=Path('milestone2781/review')
dest=run/'final-entry-replays'
dest.mkdir(exist_ok=True)
base=Path('milestone2500/review/Run.lean').read_text()
support=base[base.index('import Lean.Data.Json'):base.index('structure Inventory')]
support=support.replace('namespace SFT.Translation2500','namespace FinalRelease')
support+=base[base.index('def loadAuthority'):base.index('open SFT.MathematicsTranslation\n',base.index('def loadAuthority'))]
support+='end FinalRelease\nopen FinalRelease SFT.MathematicsTranslation\n'
main='''def main (args : List String) : IO Unit := do
  let [root,config] := args | throw (IO.userError "expected source directory and config")
  let folder : System.FilePath := root
  let cfg ← load config
  let paths ← IO.ofExcept (field cfg "paths" >>= strings)
  let deps ← IO.ofExcept (field cfg "dependencies" >>= strings)
  let files : List File ← paths.mapM fun p => do pure ⟨p,← IO.FS.readBinFile (folder / p)⟩
  let authority ← loadAuthority folder files deps
'''
positions=[2755,2756,*range(2769,2782)]
pending=[]
for pos in positions:
    manifest=json.loads((review/f'{pos}-source.json').read_bytes())
    claim=manifest['id']
    reg=json.loads((pin/'claims'/claim/'registration.json').read_bytes())
    deps=reg['dependencies']
    paths=[v['path'] for v in manifest['manifest']]+[manifest['validator'],'census/claims.json']
    if 2769<=pos<=2780:
        for dep in deps:
            paths.extend(str(p.relative_to(pin)) for p in sorted((pin/'claims'/dep).glob('certificate*.json')) if not p.name.startswith('.'))
    paths=list(dict.fromkeys(paths))
    assert all((pin/p).is_file() for p in paths)
    cfg={'paths':paths,'dependencies':deps}
    if pos==2781:
        mod='OnePresentationExecution'
        emp=json.loads((pin/'claims'/claim/'empirical_validation.json').read_bytes())['isolation_certificate']
        cfg.update(host=emp['host_platform'],implementation=emp['python_implementation'])
        invoke='''  let host ← IO.ofExcept (str cfg "host")
  let implementation ← IO.ofExcept (str cfg "implementation")
  let step ← IO.ofExcept (OnePresentationExecution.beginExecution decode files host implementation authority)
  let result ← match step with
    | .halt record => pure record
    | .proceed beginExperiment => do
      let before ← protectedSnapshot folder
      let finish ← IO.ofExcept (beginExperiment before)
      let afterState ← protectedSnapshot folder
      IO.ofExcept (finish afterState)
'''
    else:
        mod=('AIXEntry' if pos<=2756 else 'ObligationEntry')+str(pos)
        invoke='  let result ← IO.ofExcept ('+mod+'.execute '+('' if pos<=2756 else 'decode ')+'files authority)\n'
    source=dest/f'Run{pos}.lean'
    module='SFT.MathematicsTranslation.'+mod
    source.write_text('import '+module+'\n'+support+main+invoke+'  IO.println (render result)\n')
    store(dest/f'config{pos}.json',cfg)
    pending.append((pos,claim,module,source))
store(dest/'plan.json',[{'position':i,'claim':c,'module':m} for i,c,m,s in pending])
while pending:
    previous=len(pending)
    for row in pending.copy():
        pos,claim,module,source=row
        fresh=run/'results'/('normal-'+module+'.json')
        if not fresh.exists():continue
        assert json.loads(fresh.read_bytes())['exit']==0
        cfg=dest/f'config{pos}.json'
        out=dest/f'{pos}.out'
        code=guarded([lean,'-j1','-M32768','--run',source,pin,cfg],out,dest/f'{pos}.err')
        data=json.loads(out.read_bytes()) if code==0 else {}
        certificate=json.loads((pin/'claims'/claim/'certificate.json').read_bytes())
        store(dest/f'{pos}.json',dict(position=pos,claim=claim,source_sha256=digest(source),configuration_sha256=digest(cfg),exit=code,output_sha256=digest(out),halt=data.get('halt'),violations=data.get('violations'),independent_passed=data.get('independent',{}).get('passed'),native_certificate=data.get('certificate_hash'),historical_certificate=certificate.get('independent_certificate_hash'),empirical_passed=data.get('empirical',{}).get('passed')))
        print(pos,code,data.get('halt'),flush=True)
        pending.remove(row)
    if len(pending)==previous:
        if (run/'normal-summary.json').exists():raise RuntimeError('Missing imports for remaining final entries')
        time.sleep(30)
