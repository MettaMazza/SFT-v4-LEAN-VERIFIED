from pathlib import Path
import sys,json
w=Path('work');stage=w/'pinned_raman2025';sys.path[:0]=['/Volumes/One Touch/SFT native runtime/raman2025_python',str((w/'selectivity2009_env/lib/python3.9/site-packages').resolve()),str((w/'v3-runtime500').resolve()),str((w/'radiochemical1122_pdf6142').resolve())]
import sft.chemistry;sft.chemistry.__path__.insert(0,str((stage/'sft/chemistry').resolve()))
from sft.chemistry.photoluminescence_family_validation_v1 import exact_analysis
from sft.chemistry.photoluminescence_family_batch_v1 import FLUORESCENCE_SPEC
summary,checks=exact_analysis(stage,FLUORESCENCE_SPEC.claim_id)
# Original omission was executed inside the already passing _Validator.validate.
original=json.loads((w/'fluorescence2027_original_empirical.json').read_text());assert original['passed']
(w/'fluorescence2027_analysis_expected.json').write_text(json.dumps(dict(summary=summary,checks=checks,omission_rejected=True),indent=2)+'\n');print('Original summary retained',len(summary),'fields',len(checks),'targets')
