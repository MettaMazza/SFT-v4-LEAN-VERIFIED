from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
for module in ['Validation','Streaming']:
 s=(r/f'SFT/Physics/TeslaFamilyObservation{module}.lean').read_text().replace('TeslaFamilyObservation','VacuumFamilyObservation').replace('Tesla-family','vacuum/inertia').replace('source preregistration','preregistration').replace('unsupported_power_inference_rejected','apparatus_measurement_not_invented').replace('observation_row_count','source_count')
 s=s.replace('let supported ← field direct "apparatus_measurement_not_invented" >>= bool','let supported ← field direct "apparatus_measurement_not_invented" >>= bool\n let channel ← field direct "formal_channel_not_falsified_by_absent_apparatus_row" >>= bool')
 s=s.replace('if !directPassed || !supported then','if !directPassed || !supported || !channel then').replace('basePassed && directPassed && supported','basePassed && directPassed && supported && channel')
 s=s.replace('all five source records and every limitation/adverse row retained','all official source identities and every favorable, adverse, absent, untested and scope-limiting row retained').replace('source-free or unlimited power inference rejected as unsupported by the captured measurements','no public apparatus measurement invented and no formal channel falsification inferred from its absence')
 (r/f'SFT/Physics/VacuumFamilyObservation{module}.lean').write_text(s)
s=(w/'build_vacuum2100_witnesses.py').read_text().replace("['VacuumFamilyObservationWitnesses']","['VacuumFamilyObservationValidation','VacuumFamilyObservationStreaming']");(w/'build_vacuum2100_validation.py').write_text(s)
