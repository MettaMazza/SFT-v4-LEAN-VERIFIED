from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(r/'PolymerEntryProgram2087.lean').read_text().replace('SFT.Chemistry','SFT.Physics').replace('PolymerMaterialsHandoff','TeslaBoundedCavityEntry').replace('TeslaBoundedCavityEntryEvidence.runControls','TeslaBoundedCavityEntryControls.runControls');(r/'TeslaEntryProgram2088.lean').write_text(s)
s=(w/'build_polymer2087_entry_native.py').read_text().replace('polymer2087','tesla2088').replace('PolymerEntryProgram2087','TeslaEntryProgram2088').replace('SFT.Chemistry.PolymerMaterialsHandoff','SFT.Physics.TeslaBoundedCavityEntry');(w/'build_tesla2088_entry_native.py').write_text(s)
