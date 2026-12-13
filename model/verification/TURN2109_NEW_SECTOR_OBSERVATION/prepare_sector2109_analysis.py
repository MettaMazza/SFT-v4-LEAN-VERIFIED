from pathlib import Path
import sys,json
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str(root/'sft/physics')]+list(sft.physics.__path__)
from sft.physics.new_sector_complete_family_empirical_validation_v1 import NewSectorCompleteFamilyMeasurementValidator,normalized_html
from sft.physics.new_sector_complete_family_empirical_v1 import SOURCE_FILES
from sft.engine.canonical import canonical_value
raw={key:(root/SOURCE_FILES[i][0]).read_text(encoding='utf-8',errors='replace') for key,i in [('summary',3),('searches',4),('atlas',5)]}
expected={'direct':canonical_value(NewSectorCompleteFamilyMeasurementValidator(root).direct_source_certificate()),'normalized':[normalized_html(root/SOURCE_FILES[i][0])for i in [3,4,5]],'changed_record':'new-sector source record differs from its bound identity'}
(w/'sector2109_analysis_io.json').write_text(json.dumps(raw,ensure_ascii=False));(w/'sector2109_direct_expected.json').write_text(json.dumps(expected,indent=2,ensure_ascii=False));print('Original10checks and all3 normalizedHTML texts prepared')
