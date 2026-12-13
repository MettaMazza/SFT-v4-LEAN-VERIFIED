from pathlib import Path
import sys,os,subprocess,json,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.radical_reaction_network_batch_v1 import RADICAL_REACTION_NETWORK_SPEC
from sft.chemistry.generated_observational_law import GeneratedObservationalChemistryProgram
from sft.engine.canonical import canonical_value
from sft.engine.source import build_source_manifest
stage=w/'pinned_radical2004'
pin=json.loads((w/'radical2004_source_pin.json').read_text())
source=build_source_manifest(stage,tuple(stage/p for p in pin['source_manifest_files'])).manifest_hash
p=GeneratedObservationalChemistryProgram(RADICAL_REACTION_NETWORK_SPEC,source);c=p.generate_candidates();dec=tuple(p.decide_candidate(x)for x in c.candidates)
out=canonical_value(dict(registration=p.registration,census=c,decisions=dec,closure=p.closure_evidence(dec),controls=p.run_controls(),unknown_id='StopIteration'))
(w/'radical2004_original_program.json').write_text(json.dumps(out,indent=2)+'\n')
tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=':'.join([str(tc/'lib/lean'),str(r.resolve()),'/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean']))
with(w/'radical2004_program_execution.log').open('w')as f:subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192','--run',str(w/'RadicalNetworkProgram2004.lean'),source],env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
actual=next(json.loads(l)for l in(w/'radical2004_program_execution.log').read_text().splitlines()if l.startswith('{')and'"registration"'in l)
assert actual==out
(w/'radical2004_program_report.json').write_text(json.dumps({'status':'PASS','candidate_rows':256,'original_controls':4,'all_program_fields_match':True,'source_hash_test_argument':source,'scope':'Programme comparison bound to the original execution source-manifest files; empirical validation remains separate.'},indent=2)+'\n')
print('PASS original256candidate programme, closure, four controls and registrations match',flush=True)
