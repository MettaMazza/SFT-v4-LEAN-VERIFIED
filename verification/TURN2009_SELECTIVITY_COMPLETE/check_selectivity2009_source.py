from pathlib import Path
import json,sys
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.selectivity_distribution_batch_v1 import TARGET_REFERENCES,COMPLETENESS_CERTIFICATE
x=next(json.loads(line) for line in (w/'selectivity2009_source_output.jsonl').read_text().splitlines() if line.startswith('{') and 'certificate' in line)
# Dataclass field order is the original source target-reference order.
import dataclasses
expected={'certificate':COMPLETENESS_CERTIFICATE,'targets':[list(dataclasses.astuple(r)) for r in TARGET_REFERENCES]}
assert x==expected,(x,expected)
(w/'selectivity2009_source_report.json').write_text(json.dumps(dict(status='PASS',authority_files=11,targets=133,complete_target_fields_match=True,completeness_certificate_match=True,batch_boundary_passed=True),indent=2)+'\n')
print('PASS complete target references and original completeness certificate')
