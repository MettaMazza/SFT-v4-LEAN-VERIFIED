from pathlib import Path
import sys,json
w=Path('work');stage=w/'pinned_nmr2019';sys.path[:0]=[str((w/'v3-runtime500').resolve()),str((w/'radiochemical1122_pdf6142').resolve()),str((w/'accuracy1162_testdeps').resolve())]
import sft.chemistry
sft.chemistry.__path__.insert(0,str((stage/'sft/chemistry').resolve()))
from sft.chemistry.nmr_family_validation_v1 import exact_analysis
from sft.chemistry.nmr_family_batch_v1 import RELAXATION_SPEC
input=json.loads((w/'nmr2021_surface_inputs.json').read_text())[0]
summary,checks=exact_analysis(stage,RELAXATION_SPEC.claim_id)
try:exact_analysis(stage,RELAXATION_SPEC.claim_id,True);omission=False
except ValueError:omission=True
(w/'nmrrelaxation2024_analysis_input.json').write_text(json.dumps(input,ensure_ascii=False));(w/'nmrrelaxation2024_analysis_expected.json').write_text(json.dumps(dict(summary=summary,checks=checks,omission_rejected=omission),indent=2)+'\n');print('PASS original',len(summary),'summary fields',len(checks),'targets',omission)
