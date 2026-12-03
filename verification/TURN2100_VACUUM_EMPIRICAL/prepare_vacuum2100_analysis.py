from pathlib import Path
import sys,json
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str(root/'sft/physics')]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_empirical_v1 import SOURCE_FILES,SOURCE_PATH,PREREGISTRATION_PATH
from sft.physics.vacuum_inertia_drive_family_empirical_validation_v1 import VacuumInertiaDriveFamilyMeasurementValidator,pdf_text,normalized_html,ocr_text
from pypdf import PdfReader
expected=VacuumInertiaDriveFamilyMeasurementValidator(root).direct_source_certificate()
raw=dict(record_path=SOURCE_PATH,preregistration_path=PREREGISTRATION_PATH,pax_pages=[page.extract_text()or''for page in PdfReader(str(root/SOURCE_FILES[0][0])).pages],prosecution=json.loads((root/SOURCE_FILES[2][0]).read_text()),zero_point=(root/SOURCE_FILES[3][0]).read_text(encoding='utf-8',errors='replace'),casimir=(root/SOURCE_FILES[4][0]).read_text(encoding='utf-8',errors='replace'),microscope=(root/SOURCE_FILES[5][0]).read_text(encoding='utf-8',errors='replace'))
(w/'vacuum2100_analysis_io.json').write_text(json.dumps(raw,ensure_ascii=False));(w/'vacuum2100_original_direct_certificate.json').write_text(json.dumps(expected,indent=2)+'\n')
texts=[*raw['pax_pages'],* [line['text']for page in raw['prosecution']['pages']for line in page['lines']],raw['zero_point'],raw['casimir'],raw['microscope']]
chars=sorted(set(''.join(texts)));maps=[(ord(c),c.lower())for c in chars if c.lower()!=c and not 'A'<=c<='Z'];(w/'vacuum2100_lower_map.json').write_text(json.dumps(maps,ensure_ascii=False));print('PASS original direct certificate',expected['all_passed'],'source count',expected['source_count'],'lowercase mappings',len(maps),flush=True)
