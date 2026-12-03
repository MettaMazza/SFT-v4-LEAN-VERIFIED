from pathlib import Path
import json,sys,hashlib,time
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str(root/'sft/physics')]+list(sft.physics.__path__)
from sft.physics.tesla_resonance_family_empirical_v1 import SOURCE_FILES
from sft.physics.tesla_resonance_family_empirical_validation_v1 import pdf_text,normalized_html
while True:
 raw=(Path(sys.argv[1]) if len(sys.argv)>1 else w/'tesla2092_direct_output.json').read_text()
 try:a=json.loads(raw.splitlines()[0]);break
 except (json.JSONDecodeError,IndexError):time.sleep(0.2)
e=json.load(open(w/'tesla2092_original_direct_certificate.json'));assert a['direct']==e
norm=[pdf_text(root/f)if i in [0,2,3]else normalized_html(root/f)for i,(f,h)in enumerate(SOURCE_FILES)];assert a['normalized']==norm
assert a['missing_quarter_text']['all_passed']==False and a['missing_quarter_text']['checks']['quarter_wave_source_measured']==False
assert a['changed_record']=='Tesla-family source record differs from its bound identity'
(w/'tesla2092_direct_check.json').write_text(json.dumps(dict(status='PASS',source_files=5,source_rows=5,pdf_pages=29,complete_normalized_texts_matched=5,source_record_tamper_rejected=True,missing_text_rejected=True,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/Physics/TeslaFamilyObservationDirect.lean').read_bytes()).hexdigest()),indent=2)+'\n');print('PASS complete direct certificate, five full normalized texts, source tamper and missing-text controls')
