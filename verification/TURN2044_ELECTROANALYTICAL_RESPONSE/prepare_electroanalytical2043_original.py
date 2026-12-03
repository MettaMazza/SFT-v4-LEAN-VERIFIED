from pathlib import Path
import sys,json,dataclasses
from types import SimpleNamespace
w=Path('work');stage=w/'pinned_analytical2029';cid='SFT-CHEM-ELECTROANALYTICAL-RESPONSE-020';sys.path.insert(0,str((w/'v3-runtime500').resolve()));sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));sys.path.insert(0,str((w/'accuracy1162_testdeps').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((stage/'sft/chemistry').resolve()))
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER,AUTHORITIES,SOURCE_ARTIFACTS,ANALYSIS_PATH
from sft.chemistry.analytical_terminal_validation_v1 import AnalyticalTerminalValidator,exact_analysis
from sft.chemistry.generated_observational_law import GeneratedObservationalChemistryProgram
from sft.engine.canonical import canonical_value
from sft.engine.source import build_source_manifest
from sft.claim_evidence import snapshot_protected_tree
spec=SPECS_BY_NUMBER['020'];paths=list(dict.fromkeys(('sft/chemistry/analytical_terminal_batch_v1.py','sft/chemistry/analytical_terminal_validation_v1.py','sft/chemistry/analytical_terminal_laws_v1.py','sft/chemistry/generated_law.py','sft/chemistry/generated_observational_law.py','sft/physics/generated_empirical_law.py',*(p for p,_ in AUTHORITIES),*(p for p,_ in SOURCE_ARTIFACTS),'claims/'+cid+'/execution.py')))
source=build_source_manifest(stage,[stage/p for p in paths]).manifest_hash;p=GeneratedObservationalChemistryProgram(spec,source);c=p.generate_candidates();d=tuple(p.decide_candidate(x)for x in c.candidates)
out=canonical_value(dict(registration=p.registration,census=c,decisions=d,closure=p.closure_evidence(d),controls=p.run_controls(),unknown_id='StopIteration'))
(w/'electroanalytical2043_original_program.json').write_text(json.dumps(out,indent=2)+'\n');(w/'electroanalytical2043_spec.json').write_text(json.dumps(dataclasses.asdict(spec),indent=2)+'\n')
for rel in ['census','receipts/engine/model_admitted']:
 p=stage/rel
 if not p.exists():p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to((w/'v3-runtime500'/rel).resolve(),target_is_directory=True)
before=snapshot_protected_tree(stage);result=AnalyticalTerminalValidator(stage,spec).validate(SimpleNamespace(seal_hash='native-electroanalytical2043'));after=snapshot_protected_tree(stage);assert result.passed and before==after
summary,checks=exact_analysis(stage,cid)
try:exact_analysis(stage,cid,True);omission=False
except ValueError:omission=True
assert omission
(w/'electroanalytical2043_analysis_expected.json').write_text(json.dumps(dict(summary=summary,checks=checks,omission_rejected=omission),indent=2)+'\n')
(w/'electroanalytical2043_original_empirical.json').write_text(json.dumps(canonical_value(result),indent=2)+'\n');(w/'electroanalytical2043_original_report.json').write_text(json.dumps(dict(status='PASS',candidates=len(c.candidates),source_manifest_hash=source,fields=len(canonical_value(result)),messages=len(result.measurements),protected_tree_unchanged=True,entry_execution_files=paths),indent=2)+'\n');print('PASS original programme and complete empirical validator',flush=True)
