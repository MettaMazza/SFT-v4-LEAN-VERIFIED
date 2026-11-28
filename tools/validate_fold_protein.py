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
