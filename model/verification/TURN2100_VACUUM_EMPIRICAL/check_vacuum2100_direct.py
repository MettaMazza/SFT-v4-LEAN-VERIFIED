from pathlib import Path
import json,sys,hashlib
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str(root/'sft/physics')]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_empirical_v1 import SOURCE_FILES
from sft.physics.vacuum_inertia_drive_family_empirical_validation_v1 import pdf_text,normalized_html,ocr_text
raw=Path(sys.argv[1]).read_text();a=json.loads(next(line for line in raw.splitlines()if line.startswith('{')))
e=json.load(open(w/'vacuum2100_original_direct_certificate.json'));assert a['direct']==e
norm=[pdf_text(root/SOURCE_FILES[0][0]),ocr_text(root/SOURCE_FILES[2][0])]+[normalized_html(root/SOURCE_FILES[i][0])for i in [3,4,5]]
assert a['normalized']==norm,[(i,len(x),len(y),next(((j,x[max(0,j-20):j+20],y[max(0,j-20):j+20])for j,(u,v)in enumerate(zip(x,y))if u!=v),None))for i,(x,y)in enumerate(zip(a['normalized'],norm))if x!=y]
assert a['missing_pax_text']['all_passed']==False and a['missing_pax_text']['checks']['navy_mechanism_description_retained']==False
assert a['changed_record']=='vacuum/inertia source record differs from its bound identity'
(w/'vacuum2100_direct_check.json').write_text(json.dumps(dict(status='PASS',source_files=6,source_identities=5,complete_normalized_texts_matched=5,source_record_tamper_rejected=True,missing_text_rejected=True,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/Physics/VacuumFamilyObservationDirect.lean').read_bytes()).hexdigest()),indent=2)+'\n');print('PASS complete direct certificate, all five normalized texts, source tamper and missing-text controls')
