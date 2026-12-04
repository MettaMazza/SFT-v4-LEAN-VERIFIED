from pathlib import Path
import json,subprocess,hashlib,sys
w=Path('work');r=w/'turn1064_recovery';receipt=json.load(open(w/'crosssourcevector2171_empirical_native_build.json'));assert receipt['status']=='PASS';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();assert H(Path(receipt['executable']))==receipt['executable_sha256']
for row in receipt['modules']:assert H(Path(row['source']))==row['source_sha256']
assert H(r/'CrossSourceVectorValidationProgram2171.lean')==receipt['runner_sha256']
def compare(mode):
 config=w/f'crosssourcevector2171_{mode}_input.json';out=w/f'crosssourcevector2171_{mode}_output.json'
 with out.open('w')as f,(w/f'crosssourcevector2171_{mode}_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',receipt['executable'],str(config.resolve())],stdout=f,stderr=log,check=True)
 actual=json.load(open(out));expected=json.load(open(w/f'crosssourcevector2171_{mode}_expected.json'))
 if actual!=expected:
  if isinstance(actual,dict)and isinstance(expected,dict):print('Mismatch',mode,[k for k in set(actual)|set(expected)if actual.get(k)!=expected.get(k)],flush=True)
  else:print('Mismatch',mode,flush=True)
  raise AssertionError('Current native '+mode+' differs from original source')
 print('PASS complete original',mode,flush=True)
compare('check');compare('empirical')
sys.path.insert(0,str((w/'v3-runtime500').resolve()));from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
config=json.load(open(w/'crosssourcevector2171_empirical_input.json'));after=canonical_value(snapshot_protected_tree((w/'pinned1312').resolve()));assert after==config['before'];(w/'crosssourcevector2171_empirical_report.json').write_text(json.dumps(dict(status='PASS',complete_original_receipt=True,complete_source_check=True,protected_tree_unchanged=True,member_count=129,member_file_count=516,source_sha256={str(p.relative_to(r)):H(p)for p in [r/'SFT/Chemistry/ValidationVectorV2Source.lean',r/'SFT/Chemistry/ValidationVectorV2Experiment.lean',r/'SFT/Chemistry/CrossSourceReproducibilityValidationVector.lean']},executable_sha256=receipt['executable_sha256']),indent=2)+'\n')
