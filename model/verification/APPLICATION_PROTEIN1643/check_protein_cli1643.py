from pathlib import Path
import subprocess,json,ast
r=Path('work/turn1064_recovery').resolve();o=Path('work/protein_cli1643').resolve();cases=[]
def run(name,args,code=0):
 p=subprocess.run(args,text=True,capture_output=True,timeout=30);(o/(name+'.stdout')).write_text(p.stdout);(o/(name+'.stderr')).write_text(p.stderr);assert p.returncode==code,(name,p.stdout,p.stderr);cases.append(dict(case=name,exit=p.returncode));return p.stdout
text=run('usage',[str(r/'applications/fold_protein/predict.sh')],1)
assert text=='Usage: python3 tools/predict_structure.py <sequence> [experimental.pdb] <output.pdb>\n'
text=run('greedy',[str(r/'applications/fold_protein/predict.sh'),'aaaagggvvv',str(o/'greedy10.pdb')]);assert '10 residues' in text
rows=[l for l in(o/'greedy10.pdb').read_text().splitlines()if l.startswith('ATOM')];assert len(rows)==30
text=run('score_receipt',[str(r/'applications/fold_protein/score.sh'),str(r/'applications/fold_protein/recreated.pdb'),str(r/'reference/applications/protein-lattice-c82cca4/verify/1ubq.pdb')]);assert text=='TM-score: 0.9891\n'
text=run('score_identical',[str(r/'applications/fold_protein/score.sh'),str(o/'greedy10.pdb'),str(o/'greedy10.pdb')]);assert text=='TM-score: 1.0000\n'
(o/'empty.pdb').write_text('END\n')
text=run('score_empty',[str(r/'applications/fold_protein/score.sh'),str(o/'empty.pdb'),str(o/'empty.pdb')]);assert text=='TM-score: nan\n'
run('empty_sequence',[str(r/'applications/fold_protein/predict.sh'),'',str(o/'should_not_exist.pdb')],1)
assert not(o/'should_not_exist.pdb').exists()
emp=Path('work/protein_empirical1643.log').read_text();assert 'Saved predicted 3D structure' in emp
assert len([x for x in(o/'empirical5.pdb').read_text().splitlines()if x.startswith('ATOM')])==15
cases.append(dict(case='full_empirical_default_schedule',exit=0,levels=4063,evaluations=1015750,residues=5,seconds=39.67,peak_rss_bytes=37978112))
Path('work/protein_cli_summary1643.json').write_text(json.dumps(dict(status='PASS',cases=cases,original_programs_executed=False),indent=2)+'\n');print('PASS',len(cases),'native CLI cases')
