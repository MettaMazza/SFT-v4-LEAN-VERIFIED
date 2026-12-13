"""Run the original predictor and scorer fixtures through the new Lean build."""
import json,time
from pathlib import Path
import paranoid
from full_build import store,imports
r=Path(__file__).resolve().parent
d=r/'applications'
p=Path('reference/applications/protein-lattice-c82cca4/verify/1ubq.pdb')
target=d/'target5.pdb'
target.write_text('\n'.join(line for line in p.read_text().splitlines() if line.startswith('ATOM') and int(line[22:26])<=5)+'\nEND\n')
paranoid.proof_limit=8*2**30
for name,source,args in [('protein-score','ScoreMain',[d/'ubiquitin.pdb',p]),('protein-greedy','PredictMain',['aaaagggvvv',d/'greedy10.pdb']),('protein-anneal','PredictMain',['MQIFV',target,d/'empirical5.pdb'])]:
    path=Path('SFT/Applications/Protein')/(source+'.lean')
    for m in imports(path.read_text()):
        receipt=r/'results'/('normal-'+m+'.json')
        while not receipt.exists():
            if (r/'normal-summary.json').exists():raise RuntimeError('Missing fresh import '+m)
            time.sleep(15)
        assert json.loads(receipt.read_bytes())['exit']==0
    out=d/(name+'.out')
    code=paranoid.guarded([paranoid.lean,'-j1','-M8192','--run',path,*args],out,d/(name+'.err'))
    if source=='ScoreMain':
        ok=code==0 and out.read_text().strip()=='TM-score: 0.9891'
    else:
        product=Path(args[-1])
        ok=code==0 and product.is_file() and sum(l.startswith('ATOM') for l in product.read_text().splitlines())==3*len(args[0])
    store(d/(name+'.json'),dict(exit=code,passed=ok,source=str(path),output_sha256=paranoid.digest(out)))
    print(name,code,ok,flush=True)
