from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
for name in ['program','entry','experiment','measurement']:
 s=(w/f'prepare_tesla2092_{name}.py').read_text().replace('TeslaResonanceFamilyMeasurementValidator','VacuumInertiaDriveFamilyMeasurementValidator').replace('tesla_resonance_family','vacuum_inertia_drive_family').replace('TeslaFamilyObservation','VacuumFamilyObservation').replace('tesla2092','vacuum2100').replace('tesla_spec2092','vacuum_spec2100').replace("'tesla'","'vacuum'").replace("'2092'","'2100'").replace('build_tesla2092','build_vacuum2100')
 (w/f'prepare_vacuum2100_{name}.py').write_text(s)
s=(w/'build_tesla2092_witnesses.py').read_text().replace('TeslaFamilyObservation','VacuumFamilyObservation').replace('tesla2092','vacuum2100').replace('2092','2100');(w/'build_vacuum2100_witnesses.py').write_text(s)
