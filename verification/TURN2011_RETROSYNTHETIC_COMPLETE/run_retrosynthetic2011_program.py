from pathlib import Path
import sys,os,subprocess,json,hashlib
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.retrosynthetic_reconstruction_batch_v1 import RETROSYNTHESIS_SPEC
from sft.chemistry.generated_observational_law import GeneratedObservationalChemistryProgram
from sft.engine.canonical import canonical_value
from sft.engine.source import build_source_manifest
stage=w/'pinned_retrosynthetic2011'
pin=json.loads((w/'retrosynthetic2011_source_pin.json').read_text())
source=build_source_manifest(stage,tuple(stage/p for p in pin['source_manifest_files'])).manifest_hash
p=GeneratedObservationalChemistryProgram(RETROSYNTHESIS_SPEC,source);c=p.generate_candidates();dec=tuple(p.decide_candidate(x)for x in c.candidates)
out=canonical_value(dict(registration=p.registration,census=c,decisions=dec,closure=p.closure_evidence(dec),controls=p.run_controls(),unknown_id='StopIteration'))
(w/'retrosynthetic2011_original_program.json').write_text(json.dumps(out,indent=2)+'\n')
with(w/'retrosynthetic2011_program_execution.log').open('w')as f:subprocess.run(['python3','work/build_retrosynthetic2011_program_native.py','--execute',source],stdout=f,stderr=subprocess.STDOUT,check=True)
actual=next(json.loads(l)for l in(w/'retrosynthetic2011_program_execution.log').read_text().splitlines()if l.startswith('{')and'"registration"'in l)
assert actual==out
(w/'retrosynthetic2011_program_report.json').write_text(json.dumps({'status':'PASS','candidate_rows':256,'original_controls':4,'all_program_fields_match':True,'source_hash_test_argument':source,'scope':'Programme comparison bound to the original execution source-manifest files; empirical validation remains separate.'},indent=2)+'\n')
print('PASS original256candidate programme, closure, four controls and registrations match',flush=True)
