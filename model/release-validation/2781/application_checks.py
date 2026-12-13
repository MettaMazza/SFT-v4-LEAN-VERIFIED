"""Run the recreated Lean applications with release inputs in a new output directory."""
import json,time
from pathlib import Path
from full_build import imports,store
import paranoid

run=Path(__file__).resolve().parent
dest=run/'applications'
dest.mkdir(exist_ok=True)
inv=json.loads((run/'module-inventory.json').read_bytes())
paranoid.proof_limit=8*2**30
chess=dest/'chess.in'
chess.write_bytes(b'2\n853\n3364\n926\n8888\n')
protein=Path('reference/applications/protein-lattice-c82cca4')
catalog=[
    ('protein','SFT/Applications/Protein/Main.lean',[protein,dest/'ubiquitin.pdb']),
    ('go','applications/fold_go/Validation.lean',[]),
    ('chess','SFT/Applications/FoldChess/Main.lean',['reference/applications/chess-winning-d0b1996/data']),
    ('discovery','SFT/Applications/Discovery/Main.lean',[]),
    ('protein-fixtures','SFT/Applications/Protein/PredictCheck.lean',[protein])]
while catalog:
    for test in catalog.copy():
        name,source,args=test
        deps=[m for m in imports(Path(source).read_text()) if m in inv]
        receipts=[run/'results'/('normal-'+m+'.json') for m in deps]
        if any(not p.exists() for p in receipts):continue
        assert all(json.loads(p.read_bytes())['exit']==0 for p in receipts)
        capture=dest/(name+'.out')
        command=[paranoid.lean,'-j1','-M8192','--run',source,*args]
        if name=='chess':
            command=['/bin/sh','-c','input=$1; shift; exec "$@" < "$input"','chess',chess,*command]
        rc=paranoid.guarded(command,capture,dest/(name+'.err'))
        raw=capture.read_bytes()
        passed=rc==0
        if name=='protein' and passed:
            manifest=json.loads((protein/'verify/ubiquitin_24_lattice_manifest.json').read_bytes())
            passed=paranoid.digest(dest/'ubiquitin.pdb')==manifest['sha256']['constructed_pdb'] and b'PROTEIN_NATIVE_RECREATION PASS' in raw
        if name=='go':passed=passed and sum(l.startswith(b'PASS ') for l in raw.splitlines())==21
        if name=='chess':passed=passed and raw==b'3807\n'
        store(dest/(name+'.json'),dict(application=name,source=source,source_sha256=paranoid.digest(Path(source)),exit=rc,passed=passed,output_sha256=paranoid.digest(capture)))
        print(name,rc,passed,flush=True)
        catalog.remove(test)
    if catalog:
        if (run/'normal-summary.json').exists():raise RuntimeError('Remaining imports unavailable: '+str(catalog))
        time.sleep(10)
