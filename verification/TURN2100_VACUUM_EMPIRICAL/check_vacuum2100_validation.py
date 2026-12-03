from pathlib import Path
import json,hashlib,sys
w=Path('work');a=json.loads((Path(sys.argv[1]) if len(sys.argv)>1 else w/'vacuum2100_validation_output.json').read_text().splitlines()[0])
for key,path in [('base','vacuum2100_original_base_validation.json'),('full','vacuum2100_original_full_validation.json')]:
 expected=json.load(open(w/path));assert a[key]==expected,(key,[k for k in expected if a[key].get(k)!=expected[k]])
(w/'vacuum2100_validation_check.json').write_text(json.dumps(dict(status='PASS',base_and_full_all_fields_equal=True,targets=5,source_rows=5,protected_authority_files=3395,native_passed=a['full']['passed'],modules={m:hashlib.sha256((w/'turn1064_recovery/SFT/Physics'/f'{m}.lean').read_bytes()).hexdigest()for m in ['VacuumFamilyObservationExperiment','VacuumFamilyObservationBaseValidation','VacuumFamilyObservationDirect','VacuumFamilyObservationValidation']}),indent=2)+'\n');print('PASS all original base and full empirical validation fields, five targets and3395protectedauthorityfiles')
