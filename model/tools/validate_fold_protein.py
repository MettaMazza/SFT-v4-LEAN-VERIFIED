"""Validate only the native Lean recreation against preserved release data."""
from pathlib import Path
import hashlib,json,subprocess,sys
root=Path(__file__).resolve().parents[1]
source=root/'reference/applications/protein-lattice-c82cca4'
manifest=json.loads((source/'verify/ubiquitin_24_lattice_manifest.json').read_text())
for key,expected in manifest['sha256'].items():
 actual=hashlib.sha256((source/manifest['files'][key]).read_bytes()).hexdigest()
 if actual!=expected:raise SystemExit('Source hash mismatch: '+key)
if '--build' in sys.argv or not(root/'.lake/build/applications/protein/protein').exists():
 subprocess.run([sys.executable,str(root/'tools/build_fold_protein.py')],check=True)
subprocess.run([str(root/'applications/fold_protein/run.sh')],check=True)
actual=hashlib.sha256((root/'applications/fold_protein/recreated.pdb').read_bytes()).hexdigest()
assert actual==manifest['sha256']['constructed_pdb']
print('PASS 5 preserved source hashes and native PDB SHA-256 '+actual)

if '--full' in sys.argv:
 import tempfile
 for mode in ['--predictor','--scorer','--checks']:
  subprocess.run([sys.executable,str(root/'tools/build_fold_protein.py'),mode,'--incremental'],check=True)
 subprocess.run([str(root/'.lake/build/applications/protein/predict_check'),str(source)],check=True)
 with tempfile.TemporaryDirectory(prefix='sft-native-protein-')as temp:
  temp=Path(temp)
  target=temp/'target5.pdb'
  lines=[line for line in(source/'verify/1ubq.pdb').read_text().splitlines()if line.startswith('ATOM')and int(line[22:26])<=5]
  target.write_text('\n'.join(lines)+'\nEND\n')
  subprocess.run([str(root/'applications/fold_protein/predict.sh'),'MQIFV',str(target),str(temp/'empirical5.pdb')],check=True)
  subprocess.run([str(root/'applications/fold_protein/predict.sh'),'aaaagggvvv',str(temp/'greedy10.pdb')],check=True)
  subprocess.run([str(root/'applications/fold_protein/score.sh'),str(root/'applications/fold_protein/recreated.pdb'),str(source/'verify/1ubq.pdb')],check=True)
 print('PASS complete native predictor/scorer and full original cooling schedule')
