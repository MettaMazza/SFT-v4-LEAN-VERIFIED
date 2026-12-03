from pathlib import Path
import sys,json,hashlib
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str(root/'sft/physics')]+list(sft.physics.__path__)
from sft.physics.tesla_resonance_family_empirical_v1 import SOURCE_FILES,SOURCE_PATH,PREREGISTRATION_PATH
from sft.physics.tesla_resonance_family_empirical_validation_v1 import TeslaResonanceFamilyMeasurementValidator,pdf_text,normalized_html
from pypdf import PdfReader
validator=TeslaResonanceFamilyMeasurementValidator(root);expected=validator.direct_source_certificate();raw=[]
for i,(f,h) in enumerate(SOURCE_FILES):
 p=root/f
 if i in [0,2,3]:raw.append(dict(path=f,kind='pdf',pages=[page.extract_text()or''for page in PdfReader(str(p)).pages]))
 else:raw.append(dict(path=f,kind='html',text=p.read_text(encoding='utf-8',errors='replace')))
(w/'tesla2092_analysis_io.json').write_text(json.dumps(dict(record_path=SOURCE_PATH,preregistration_path=PREREGISTRATION_PATH,sources=raw),ensure_ascii=False))
(w/'tesla2092_original_direct_certificate.json').write_text(json.dumps(expected,indent=2)+'\n')
print('PASS original direct source certificate',expected['all_passed'],expected['observation_row_count'],'rows;',sum(len(x.get('pages',[]))for x in raw),'PDF pages',flush=True)
