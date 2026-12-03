from pathlib import Path
import json,hashlib
w=Path('work');a=json.loads(next(l for l in (w/'sector2109_validation_output.json').read_text().splitlines() if l.startswith('{')))
for key in ['base','full']:
 e=json.load(open(w/f'sector2109_original_{key}_validation.json'));assert a[key]==e,(key,[k for k in e if a[key].get(k)!=e[k]])
n=len(json.load(open(w/'sector2109_measurement_input.json'))['before']['file_hashes'])
(w/'sector2109_validation_check.json').write_text(json.dumps(dict(status='PASS',base_and_full_all_fields_equal=True,targets=5,source_rows=5,protected_authority_files=n,native_passed=a['full']['passed'],modules={m:hashlib.sha256((w/'turn1064_recovery/SFT/Physics'/f'{m}.lean').read_bytes()).hexdigest()for m in ['NewSectorObservationExperiment','NewSectorObservationBaseValidation','NewSectorObservationDirect','NewSectorObservationValidation']}),indent=2)+'\n');print('PASS all original base/full measurement fields and',n,'protected files')
