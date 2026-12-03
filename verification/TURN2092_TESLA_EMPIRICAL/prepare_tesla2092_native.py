from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(r/'TeslaEntryProgram2091.lean').read_text().replace('TeslaResonantTransferEntry','TeslaFamilyObservation').replace('TeslaFamilyObservationControls.runControls','TeslaFamilyObservationEvidence.runControls');(r/'TeslaEntryProgram2092.lean').write_text(s)
s=(w/'build_tesla2091_entry_native.py').read_text().replace('2091','2092').replace('TeslaResonantTransferEntry','TeslaFamilyObservation').replace('tesla2090_entry_program_native_build','tesla2091_entry_program_native_build');(w/'build_tesla2092_entry_native.py').write_text(s)
